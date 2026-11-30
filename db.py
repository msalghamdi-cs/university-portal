"""
db.py - MySQL connection helper for the University Management System.

* Reads connection settings from `.env` (DB_HOST, DB_PORT, DB_USER, DB_PASSWORD, DB_NAME).
* Uses a lazily-created connection pool (mysql-connector-python).
* Every helper takes parameterised SQL (`%s` placeholders) - never format user input into SQL.
"""
import os
from contextlib import contextmanager

import mysql.connector
from mysql.connector import pooling
from dotenv import load_dotenv

load_dotenv(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".env"))

DB_CONFIG = {
    "host": os.getenv("DB_HOST", "localhost"),
    "port": int(os.getenv("DB_PORT", "3306")),
    "user": os.getenv("DB_USER", "root"),
    "password": os.getenv("DB_PASSWORD", ""),
    "database": os.getenv("DB_NAME", "universitydb"),
    "charset": "utf8mb4",
    "collation": "utf8mb4_0900_ai_ci",
    # Reads run in autocommit mode (always see fresh data);
    # writes explicitly open a transaction via `transaction()`.
    "autocommit": True,
}

_pool = None


def get_pool():
    """Create the pool on first use so the app can start even if MySQL is briefly down."""
    global _pool
    if _pool is None:
        _pool = pooling.MySQLConnectionPool(
            pool_name="university_pool",
            pool_size=max(1, min(32, int(os.getenv("DB_POOL_SIZE", "10")))),
            pool_reset_session=True,
            **DB_CONFIG,
        )
    return _pool


def get_connection():
    return get_pool().get_connection()


def query(sql, params=None, one=False):
    """Run a SELECT and return a list of dict rows (or a single dict / None when one=True)."""
    conn = get_connection()
    try:
        cur = conn.cursor(dictionary=True, buffered=True)
        try:
            cur.execute(sql, tuple(params or ()))
            rows = cur.fetchall()
        finally:
            cur.close()
    finally:
        conn.close()  # returns the connection to the pool
    if one:
        return rows[0] if rows else None
    return rows


def scalar(sql, params=None, default=0):
    """Return the first column of the first row."""
    row = query(sql, params, one=True)
    if not row:
        return default
    value = next(iter(row.values()))
    return default if value is None else value


@contextmanager
def transaction():
    """
    Yield a dictionary cursor inside an explicit transaction.
    Commits on success, rolls back on ANY exception (and re-raises it).
    """
    conn = get_connection()
    cur = None
    try:
        conn.start_transaction()
        cur = conn.cursor(dictionary=True, buffered=True)
        yield cur
        conn.commit()
    except Exception:
        try:
            conn.rollback()
        except mysql.connector.Error:
            pass
        raise
    finally:
        if cur is not None:
            cur.close()
        conn.close()


def execute(sql, params=None):
    """Run a single INSERT/UPDATE/DELETE in its own transaction. Returns (lastrowid, rowcount)."""
    with transaction() as cur:
        cur.execute(sql, tuple(params or ()))
        return cur.lastrowid, cur.rowcount


def next_id(cur, table, column):
    """
    Compute COALESCE(MAX(id), 0) + 1 for tables WITHOUT AUTO_INCREMENT.
    `table`/`column` come only from trusted code configuration (never from user input).
    Runs inside the caller's transaction with a locking read to avoid races.
    """
    cur.execute(f"SELECT COALESCE(MAX(`{column}`), 0) + 1 AS next_id FROM `{table}` FOR UPDATE")
    return int(cur.fetchone()["next_id"])


def check_connection():
    """Return (ok, message) - used at startup and by the /health endpoint."""
    try:
        row = query("SELECT DATABASE() AS db, VERSION() AS version", one=True)
        return True, f"Connected to '{row['db']}' (MySQL {row['version']})"
    except mysql.connector.Error as exc:
        return False, f"Database connection failed: {exc}"


# University Management System

A Flask + MySQL (`universitydb`) + Bootstrap 5 web application with three role-based portals:
**Admin**, **Instructor** and **Student**.

## Quick start (Windows / PowerShell)

```powershell
python -m venv venv
.\venv\Scripts\python.exe -m pip install -r requirements.txt
# edit .env if your MySQL credentials differ
.\venv\Scripts\python.exe app.py
```

Then open http://127.0.0.1:5000. A health check is available at http://127.0.0.1:5000/health.

### Demo accounts (also available via "Demo Quick-Fill" on the login page)

| Role       | Email                  | Password      |
|------------|------------------------|---------------|
| Admin      | admin@university.edu   | `admin123`    |
| Instructor | mgzahrani@uqu.edu.sa   | `Murdi#4421!` |
| Student    | s4441594@uqu.edu.sa    | `123456`      |

## Project structure

```
app.py              Flask app factory, navigation, error handlers, security headers
db.py               MySQL connection pool + query/transaction/next_id helpers (.env driven)
security.py         Password check (plaintext OR SHA-256), RBAC decorators, CSRF
crud.py             Declarative CRUD engine (list/search/filter/paginate + add/update/delete)
helpers.py          Formatting, friendly MySQL error messages, shared lookups
blueprints/
  auth.py           Login / logout
  admin.py          Dashboard + Students, Instructors, Users, Departments, Courses, Study Plans,
                    Plan Courses, Enrollments, Schedules, Buildings, Classrooms, Semesters, Clubs
  instructor.py     Dashboard, roster, Exams / Grades / Attendance (scoped to own courses)
  student.py        Dashboard + club, Course Registration, Schedule, Grades, Attendance
templates/          Jinja2 templates (base layout, generic crud.html, portal pages)
static/             CSS + JS (modal population, dependent selects, validation)
```

## Key behaviours

* **Passwords** - login accepts the stored value as plaintext *or* as a SHA-256 hex digest
  (`SHA2(pwd, 256)`). New/changed passwords are stored as SHA-256.
* **RBAC** - `@role_required('Admin' | 'Instructor' | 'Student')` on every route; instructors
  only see/modify exams, grades and attendance of their own courses (row-level scope + option whitelists).
* **IDs** - tables without `AUTO_INCREMENT` accept a manual ID or compute `COALESCE(MAX(id),0)+1`
  inside the insert transaction.
* **Safe deletes** - foreign-key violations are caught and shown as friendly alerts. Where it makes sense
  the delete dialog offers an opt-in "also remove/unlink dependent records" checkbox executed in one transaction.
* **Security** - parameterised SQL everywhere, CSRF tokens on all POST forms, session fixation protection,
  HttpOnly/SameSite cookies, basic security headers.

For production, set a strong `SECRET_KEY` in `.env` and serve with a WSGI server (e.g. `waitress-serve app:app`).


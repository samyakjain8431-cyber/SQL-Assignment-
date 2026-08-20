import sqlite3
from pathlib import Path

DB_PATH = Path("college.db")
SQL_PATH = Path("college_assignment.sql")


def fetch_all(cursor, query):
    cursor.execute(query)
    return cursor.fetchall()


def print_rows(title, rows):
    print(f"\n=== {title} ===")
    if not rows:
        print("(no rows)")
        return
    for row in rows:
        print(row)


with sqlite3.connect(DB_PATH) as conn:
    conn.executescript(SQL_PATH.read_text(encoding="utf-8"))
    cur = conn.cursor()

    print_rows("SELECT * FROM students", fetch_all(cur, "SELECT * FROM students"))
    print_rows("SELECT name, cgpa FROM students", fetch_all(cur, "SELECT name, cgpa FROM students"))
    print_rows("SELECT * FROM students WHERE cgpa > 8.0", fetch_all(cur, "SELECT * FROM students WHERE cgpa > 8.0"))

    print_rows("SELECT COUNT(*) FROM students", fetch_all(cur, "SELECT COUNT(*) FROM students"))
    print_rows("SELECT AVG(cgpa) FROM students", fetch_all(cur, "SELECT AVG(cgpa) FROM students"))
    print_rows("SELECT MAX(cgpa) FROM students", fetch_all(cur, "SELECT MAX(cgpa) FROM students"))
    print_rows("SELECT MIN(cgpa) FROM students", fetch_all(cur, "SELECT MIN(cgpa) FROM students"))
    print_rows("SELECT SUM(cgpa) FROM students", fetch_all(cur, "SELECT SUM(cgpa) FROM students"))

    print_rows(
        "SELECT department, COUNT(*) FROM students GROUP BY department",
        fetch_all(cur, "SELECT department, COUNT(*) FROM students GROUP BY department"),
    )
    print_rows(
        "SELECT department, AVG(cgpa) FROM students GROUP BY department",
        fetch_all(cur, "SELECT department, AVG(cgpa) FROM students GROUP BY department"),
    )

"""Build (or rebuild) dataset/notes_dataset.db from dataset/notes_dataset.sql.

Usage:  python dataset/build_db.py
Safe to run again at any time: the script drops and recreates all six tables,
so it also resets the data after practising UPDATE, INSERT or DELETE.
Needs only Python 3 (sqlite3 is part of the standard library).
"""
import pathlib
import sqlite3
import sys

HERE = pathlib.Path(__file__).resolve().parent
SQL_FILE = HERE / "notes_dataset.sql"
DB_FILE = HERE / "notes_dataset.db"
EXPECTED = {"Suppliers": 4, "Customers": 8, "Employees": 4,
            "Products": 8, "Orders": 12, "OrderItems": 22}


def main() -> int:
    if not SQL_FILE.exists():
        print(f"Missing {SQL_FILE}", file=sys.stderr)
        return 1
    con = sqlite3.connect(DB_FILE)
    try:
        con.executescript(SQL_FILE.read_text(encoding="utf-8"))
        con.execute("PRAGMA foreign_keys = ON")
        problems = con.execute("PRAGMA foreign_key_check").fetchall()
        ok = not problems
        for table, expected in EXPECTED.items():
            # Table names come from the fixed EXPECTED dict above, not from user input.
            count = con.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
            flag = "ok" if count == expected else f"EXPECTED {expected}"
            ok = ok and count == expected
            print(f"{table:<11}{count:>3} rows  {flag}")
        if problems:
            print("Foreign key problems:", problems, file=sys.stderr)
    finally:
        con.close()
    print(f"Built {DB_FILE.name} (SQLite {sqlite3.sqlite_version})" if ok
          else "Build finished with problems")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())

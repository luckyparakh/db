"""Run SQL against the notes dataset and print the result as a table.

Usage:
    python dataset/run_sql.py "SELECT Name, City FROM Customers ORDER BY Name"
    python dataset/run_sql.py practice/my_query.sql
    python dataset/run_sql.py practice/my_update.sql --commit

By default nothing is saved: the statements run inside a transaction that is
rolled back, so UPDATE / INSERT / DELETE practice shows its effect without
changing the data. Add --commit to keep the changes. To reset the data,
run:  python dataset/build_db.py
"""
import pathlib
import sqlite3
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve().parent
DB_FILE = HERE / "notes_dataset.db"
MAX_ROWS = 200  # keeps accidental cross joins readable


def split_statements(sql: str) -> list[str]:
    """Split a script into complete statements using SQLite's own parser."""
    statements, current = [], ""
    for char in sql:
        current += char
        # Test at every semicolon; one inside a quoted string is not a statement end.
        if char == ";" and sqlite3.complete_statement(current):
            if current.strip():
                statements.append(current.strip())
            current = ""
    if current.strip():
        statements.append(current.strip())
    return statements


def show(cursor: sqlite3.Cursor) -> None:
    if cursor.description is None:
        print(f"OK, {cursor.rowcount} row(s) affected" if cursor.rowcount >= 0 else "OK")
        return
    headers = [d[0] for d in cursor.description]
    rows = cursor.fetchmany(MAX_ROWS + 1)
    cut = len(rows) > MAX_ROWS
    rows = [["NULL" if v is None else str(v) for v in r] for r in rows[:MAX_ROWS]]
    widths = [max(len(h), *(len(r[i]) for r in rows)) if rows else len(h)
              for i, h in enumerate(headers)]
    print(" | ".join(h.ljust(w) for h, w in zip(headers, widths)))
    print("-+-".join("-" * w for w in widths))
    for r in rows:
        print(" | ".join(v.ljust(w) for v, w in zip(r, widths)))
    print(f"({len(rows)} row(s){', output cut at ' + str(MAX_ROWS) if cut else ''})")


def main(argv: list[str]) -> int:
    args = [a for a in argv if a != "--commit"]
    commit = "--commit" in argv
    if len(args) != 1:
        print(__doc__)
        return 2
    source = pathlib.Path(args[0])
    sql = source.read_text(encoding="utf-8") if source.suffix == ".sql" and source.exists() else args[0]
    if not DB_FILE.exists():
        built = subprocess.run([sys.executable, str(HERE / "build_db.py")])
        if built.returncode != 0:
            return built.returncode
    con = sqlite3.connect(DB_FILE, isolation_level=None)  # explicit transactions
    try:
        con.execute("PRAGMA foreign_keys = ON")
        con.execute("BEGIN")
        for statement in split_statements(sql):
            show(con.execute(statement))
            print()
        con.execute("COMMIT" if commit else "ROLLBACK")
        if not commit:
            print("Nothing was saved (run with --commit to keep changes).")
    except sqlite3.Error as error:
        if con.in_transaction:
            con.execute("ROLLBACK")
        print(f"SQL error: {error}", file=sys.stderr)
        return 1
    finally:
        con.close()
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

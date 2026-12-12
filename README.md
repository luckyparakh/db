# SQL course folder

A study folder for learning SQL from *SQL Queries for Mere Mortals* with Claude Code
in VS Code. The files in `log/` are both the progress tracker and the teaching notes.

## First-time setup

1. Install the Claude Code extension in VS Code and sign in.
2. Open this folder in VS Code (File > Open Folder).
3. Copy your EPUB of the book into `book/`.
4. Check that Python 3 is installed: run `python --version` in the VS Code terminal
   (on some systems the command is `python3`).
5. Build the dataset: `python dataset/build_db.py`. It should list six tables and
   end with "Built notes_dataset.db".

## Every session

Open the folder, open the Claude Code panel, and say:

> continue my SQL study

Claude reads `CLAUDE.md` and `log/progress.md`, tells you where you stopped, and
carries on from there.

## What is where

| Path | Contents |
| --- | --- |
| `CLAUDE.md` | The study rules Claude follows every session |
| `log/progress.md` | Plan, diagnostic, chapter progress, mistake log, review schedule, session log |
| `log/notes-dataset.md` | The notes dataset: schema diagram, tables, planted cases, all rows |
| `log/part-1/` | Part I overview and one file per chapter |
| `dataset/notes_dataset.sql` | Script that creates and loads the dataset |
| `dataset/build_db.py` | Builds or resets the database |
| `dataset/run_sql.py` | Runs a query and prints the result |
| `book/` | Your copy of the book |
| `practice/` | Your own `.sql` files |

## Trying a query yourself

```
python dataset/run_sql.py "SELECT Name, City FROM Customers ORDER BY Name"
python dataset/run_sql.py practice/my_query.sql
```

Nothing is saved unless you add `--commit`. To reset the data at any time, run
`python dataset/build_db.py` again.

## Backup

Everything here is plain text, so a copy of this folder is a complete backup.

# SQL Learning Log

Started 6 December 2026. Exported from the Claude doc to this folder on 11 December 2026.

## How to use this log

This log holds the study plan, diagnostic results, mistakes and review dates for learning SQL from one book. Claude updates it at the end of each study session.

To continue, open this folder in VS Code, open the Claude Code panel and say "continue my SQL study". Claude reads `CLAUDE.md`, the session log and the review schedule, then picks up from the last entry.

The log has a second purpose: by the end of the book it should be complete enough to revise and teach SQL from on its own, without opening the book or anything else.

It is organised in files. `log/progress.md` (this file) holds the plan and the trackers. `log/notes-dataset.md` holds the schema and data used in every worked example. Each part of the book has a folder under `log/`, and each chapter has its own file in its part's folder, added when the chapter is started.

## The book

*SQL Queries for Mere Mortals: A Hands-On Guide to Data Manipulation in SQL* by John L. Viescas (Pearson, 2018). It runs to about 220,000 words: 22 chapters in six parts, plus four appendices.

| Part | Chapters | Covers |
| --- | --- | --- |
| I. Relational Databases and SQL | 1–3 | What "relational" means, sound database structure, history of SQL |
| II. SQL Basics | 4–6 | Simple queries, expressions, filtering |
| III. Working with Multiple Tables | 7–11 | Sets, INNER and OUTER JOINs, UNIONs, subqueries |
| IV. Summarizing and Grouping Data | 12–14 | Aggregates, GROUP BY, HAVING |
| V. Modifying Sets of Data | 15–17 | UPDATE, INSERT, DELETE |
| VI. Solving Tough Problems | 18–22 | "NOT" and "AND" problems, condition testing, driver tables, complex group calculations, window functions |
| VII. Appendices | A–D | SQL standard diagrams, sample database schemas, date and time functions, suggested reading |

## Study method

Retention comes from recalling without looking, spacing that recall over growing gaps, and writing real queries. Rereading and summaries fade within weeks.

The loop for each chapter:

1. **Checklist.** Claude reads the chapter and lists every point and nuance. The learner sees the topic titles only; the detail is revealed as each topic is taught.
2. **Opening questions.** A few unmarked questions before any teaching. Trying first makes the explanation stick.
3. **Teach one topic at a time.** Each topic gets a plain-language explanation, an example on the notes dataset, then one to three quick questions before the next topic starts.
4. **Chapter test.** Mixed questions with no hint about which topic each belongs to.
5. **Harder problems.** Multi-step problems. For the design chapters these are badly designed tables to fix.
6. **Explain back.** The learner states the chapter in a few lines. Claude corrects it and the result becomes "Key ideas".
7. **Write up.** Claude completes the chapter's file and updates the checklist and the mistake log.
8. **Spaced review.** Later sessions retest earlier topics, which is what moves a topic to Retained.

The learner does not need to read a chapter first. Claude teaches from the book in the book's order, and the book stays available for more depth.

Questions are mostly "write the statement". Two other kinds are used because nuances hide there: "what will this query return?" and "what is wrong with this query?". Claude runs the learner's statements on the notes dataset and shows the real result. For extra practice, the learner works the book's end-of-chapter problems on the book's sample databases.

Every topic carries one of four statuses:

| Status | Meaning |
| --- | --- |
| Not taught | Listed, not yet explained |
| Taught | Explained with an example |
| Passed | Answered correctly in the same session |
| Retained | Answered correctly again in a later session |

Rules that make it last:

- **Spaced review.** Each session opens with 10 minutes of mixed problems from older chapters, revisited at about 1, 3, 7, 21 and 60 days.
- **Mixed topics.** From Part III onward, review problems do not say which technique to use.
- **A project of your own.** Around chapter 8, pick data you care about and query it.
- **No peeking.** Answer from memory first, then check.

## Teaching notes format

Every chapter has its own file, written in the same nine sections so it can be revised and taught from in order.

1. **Goal.** What a learner should be able to do after the chapter.
2. **Checklist.** Every topic of the chapter with its book section and status.
3. **Opening questions.** The questions asked before teaching, the learner's first answers, and the corrections.
4. **Topic notes.** For each topic: a plain-language explanation, an example on the notes dataset with its result, the nuances, the check questions with answers, and how to teach it.
5. **Chapter test.** The mixed questions with answers.
6. **Harder problems.** With worked answers.
7. **Key ideas.** The chapter in the learner's own words, corrected.
8. **Common mistakes.** The learner's own from the sessions, plus the ones most people make.
9. **Book reference.** The chapter and sections, for further reading only.

Rules for the notes:

- **Self-sufficient.** Every point and nuance of a chapter is written into its file in plain words, with examples and answers, so the file can be revised and taught from without the book.
- **Own words.** The learner's explain-back, corrected by Claude, becomes "Key ideas".
- **Original, not copied.** Explanations and examples are written fresh. Nothing is copied from the book; its sections are named for further reading only.
- **Distilled.** The notes record what was taught and learned, not a transcript of each session.
- **Two datasets.** Notes and teaching questions use the notes dataset; extra practice uses the book's sample databases.
- **Teach-back.** At the end of each part, the learner teaches it to Claude playing a confused student.
- **Backup.** The log is plain Markdown, so a copy of this folder is a complete backup.

## Pace and plan

The proposed pace is 4 sessions a week of about 45 minutes. The first estimate of 10 weeks assumed the learner read each chapter alone. Teaching topic by topic takes more sittings per chapter, so the finish date will be re-estimated after Part I. Chapters 1–3 are taught first, topic by topic: chapter 1 in full, and chapters 2 and 3 trimmed to what affects query writing with every other point still listed. Chapters 4–6 get extra care on ORDER BY, date filters and NULLs.

| Weeks | Chapters | Focus |
| --- | --- | --- |
| 1 | 1–3 | Taught topic by topic; chapter 1 in full, chapters 2 and 3 trimmed |
| 2 | 4–6 | SELECT, expressions, filtering |
| 3–5 | 7–11 | Joins and subqueries; the most practice time |
| 6 | 12–14 | Aggregates, GROUP BY, HAVING |
| 7 | 15–17 | UPDATE, INSERT, DELETE |
| 8–10 | 18–22 | Hard problems and window functions; the most practice time |

## Diagnostic

Ten questions were set on 6 December 2026 and marked the same day: 2 correct, 2 partly correct, 6 not yet. Basic SELECT, WHERE and simple joins are in place. The gaps are ORDER BY versus GROUP BY, NULLs, date filters, outer joins, HAVING, subqueries and window functions. The questions are Claude's own, not taken from the book.

Rules: answer from memory, without looking anything up. "Don't know" is a valid answer and tells Claude where to start.

All questions use these two tables:

```
Customers (CustomerID, Name, City)
Orders    (OrderID, CustomerID, OrderDate, Amount)
```

| # | Question | Tests chapters | Result | What to fix |
| --- | --- | --- | --- | --- |
| 1 | What is a primary key, what is a foreign key, and which column in Orders is a foreign key? | 1–2 | Correct | Also true: OrderID is the primary key of Orders, and a primary key is never NULL. |
| 2 | Write a query that lists the names of customers in Mumbai, sorted A to Z. | 4, 6 | Partly | The filter is right; the sort is missing. Add `ORDER BY Name`. |
| 3 | Write a query for orders placed in 2026 with Amount between 1,000 and 5,000. | 6 | Partly | `~=` is not SQL; filter the year with a date range. "Between" includes 1,000 and 5,000. |
| 4 | Some customers have NULL in City. Does `WHERE City <> 'Delhi'` return those rows? Why or why not? | 5–6 | Not yet | No. A comparison with NULL is unknown, and WHERE keeps only rows where the test is true. |
| 5 | Show each order's date and amount next to the customer's name. | 8 | Correct | Works as written. The modern form is `INNER JOIN ... ON`. |
| 6 | List every customer with their number of orders, including customers who have no orders. | 9, 12–13 | Not yet | Needs `LEFT JOIN` to keep customers with no orders, `GROUP BY` the customer, and the alias `c` defined. |
| 7 | What is the difference between WHERE and HAVING? | 14 | Not yet | WHERE filters rows before grouping; HAVING filters groups after. |
| 8 | Show the total order amount per city, only for cities whose total is above 50,000. | 13–14 | Not yet | Needs `GROUP BY c.City` and `HAVING SUM(o.Amount) > 50000`. ORDER BY only sorts. |
| 9 | Find customers who have never placed an order. Give two different ways if you can. | 9, 11, 18 | Not yet | `LEFT JOIN` and keep rows where the order is NULL, or `NOT EXISTS` with a subquery. |
| 10 | For each customer, list their orders with a rank by Amount within that customer, largest first. | 22 | Not yet | Sorting is not ranking. Needs `RANK() OVER (PARTITION BY CustomerID ORDER BY Amount DESC)`. |

## Chapter progress

Chapter 1 was started on 11 December 2026. No chapter is finished yet.

| Ch | Chapter | Status |
| --- | --- | --- |
| 1 | What Is Relational? | In progress: all 14 topics passed (1–2 retained); chapter test set |
| 2 | Ensuring Your Database Structure Is Sound | Not started |
| 3 | A Concise History of SQL | Not started |
| 4 | Creating a Simple Query | Not started |
| 5 | Getting More Than Simple Columns | Not started |
| 6 | Filtering Your Data | Not started |
| 7 | Thinking in Sets | Not started |
| 8 | INNER JOINs | Not started |
| 9 | OUTER JOINs | Not started |
| 10 | UNIONs | Not started |
| 11 | Subqueries | Not started |
| 12 | Simple Totals | Not started |
| 13 | Grouping Data | Not started |
| 14 | Filtering Grouped Data | Not started |
| 15 | Updating Sets of Data | Not started |
| 16 | Inserting Sets of Data | Not started |
| 17 | Deleting Sets of Data | Not started |
| 18 | "NOT" and "AND" Problems | Not started |
| 19 | Condition Testing | Not started |
| 20 | Using Unlinked Data and "Driver" Tables | Not started |
| 21 | Performing Complex Calculations on Groups | Not started |
| 22 | Partitioning Data into Windows | Not started |

## Mistake log

Twenty-three mistakes are logged: ten from the diagnostic on 6 December 2026, six from the chapter 1 opening questions on 11 December 2026, two from chapter 1 topic questions on 14 December 2026, three on 22 December 2026, one on 23 December 2026 and one on 25 December 2026. Each one is retested until it is answered correctly from memory.

| Date | Ch | What went wrong | Correct idea | Retest |
| --- | --- | --- | --- | --- |
| 6 Dec 2026 | 4 | Left out the sort when asked for A to Z | Add `ORDER BY Name` | Start of chapter 4 |
| 6 Dec 2026 | 4 | Wrote `orderby` as one word | `ORDER BY` is two words | Start of chapter 4 |
| 6 Dec 2026 | 6 | Used `~=` to filter a year | Use a date range: `OrderDate >= '2026-01-01' AND OrderDate < '2027-01-01'` | Start of chapter 4 |
| 6 Dec 2026 | 6 | Used `>` and `<` for "between" | "Between" includes both ends: `BETWEEN 1000 AND 5000` | Start of chapter 4 |
| 6 Dec 2026 | 5–6 | Did not know how NULL behaves in a comparison | Any comparison with NULL is unknown, so the row is dropped; test with `IS NULL` | Start of chapter 4 |
| 6 Dec 2026 | 9, 13 | Counted per customer without GROUP BY, with a join that drops customers who have no orders | `LEFT JOIN` from Customers, `COUNT(o.OrderID)`, `GROUP BY` the customer | With chapters 9 and 13 |
| 6 Dec 2026 | 13–14 | Used ORDER BY where GROUP BY was needed, and did not filter the total | ORDER BY sorts rows; GROUP BY makes one row per group; `HAVING` filters groups | With chapters 13–14 |
| 6 Dec 2026 | 14 | Could not state WHERE versus HAVING | WHERE filters rows before grouping; HAVING filters groups after | With chapter 14 |
| 6 Dec 2026 | 9, 11 | No method for "customers with no orders" | `LEFT JOIN` with `IS NULL`, or `NOT EXISTS` with a subquery | With chapters 9 and 11 |
| 6 Dec 2026 | 22 | Sorted by amount instead of ranking within each customer | `RANK() OVER (PARTITION BY CustomerID ORDER BY Amount DESC)` | With chapter 22 |
| 11 Dec 2026 | 1 | Defined table, row and column too loosely ("group of data") | A table is about one subject; a row is one instance of it; a column is one fact about it | Ch 1 topics 5–7 |
| 11 Dec 2026 | 1 | Knew shuffling rows changes nothing, but not why | Rows have no built-in order; order is asked for at query time with `ORDER BY` | Ch 1 topic 7: answered correctly 23 Dec 2026 |
| 11 Dec 2026 | 1 | Said an order has only one product | An order can hold many products; in OrderItems only the OrderID + ProductID pair is unique | Ch 1 topic 8: answered correctly 23 Dec 2026 |
| 11 Dec 2026 | 1 | Called order–product two one-to-many links, not many-to-many | "Many" in both directions is many-to-many; the linking table OrderItems turns it into two one-to-many links | Ch 1 topic 13: answered correctly 25 Dec 2026 |
| 11 Dec 2026 | 1 | Said a view is always read-only and built on one table | A view stores only its query, can draw on several tables, and is not always read-only | Ch 1 topic 10: mostly right 25 Dec 2026 (missed "stores no copy"); retest in chapter test |
| 11 Dec 2026 | 1 | Said "relational" means tables are related to each other | "Relation" is a set-theory term for a table; "relational" means built from relations | Ch 1 topic 3 |
| 14 Dec 2026 | 1 | Called an unlabelled, unordered photo folder a database | A database needs organised data kept for a purpose; a heap of data is not one | Ch 1 chapter test |
| 14 Dec 2026 | 1 | Said the shop database does not record sales | Orders and OrderItems are the sales; to find what is missing, read the tables and their columns | Ch 1 chapter test |
| 22 Dec 2026 | 1 | Asked from memory what a database needs, answered "relation" | A database is organised data kept for a purpose | Answered correctly 25 Dec 2026 |
| 22 Dec 2026 | 1 | Again said "relational" means the data is related (second time); then gave the "database" reason for why a one-table database is relational | "Relation" = table; a relational database is made of tables, linked or not; foreign keys are not the reason for the name | Ch 1 chapter test |
| 22 Dec 2026 | 1 | Could not name the problems Codd set out to fix | Redundancy, weak integrity, dependence on physical storage | Ch 1 chapter test |
| 23 Dec 2026 | 1 | Recalled only half of what a database needs ("organised", not "kept for a purpose") | A database is organised data kept for a purpose: both parts | Answered correctly 25 Dec 2026 |
| 25 Dec 2026 | 1 | Called Customers–Orders one-to-one | One customer has many orders (Aarav Shah has three), so it is one-to-many | Ch 1 chapter test |

## Spaced review schedule

The diagnostic retest (questions 2, 3 and 4, from memory) is due at the start of chapter 4, where those topics are taught. The other diagnostic gaps are retested as their chapters are covered.

Once a chapter is finished, it is reviewed about 1, 3, 7, 21 and 60 days later, and each review date is listed here.

Informal warm-ups before chapter 1 is finished:

| Date | What was retested | Result |
| --- | --- | --- |
| 22 Dec 2026 | Ch 1 topics 1 and 2, from memory, after an 8-day gap | Topic 2 right, so Retained. Topic 1 wrong ("relation" instead of organised data kept for a purpose); right on retry the same day; retest next session. |
| 23 Dec 2026 | Ch 1 topic 1, from memory | Half: "organised" without "kept for a purpose"; completed when prompted. Still Passed; retest next session. |
| 25 Dec 2026 | Ch 1 topic 1, from memory | Correct ("organised and purpose"), so Retained. |

## Session log

| Date | What happened |
| --- | --- |
| 25 Dec 2026 | Chapter 1, topics 10–14. Topic 1 recalled correctly, so Retained. Topic 10 (views) Passed, with one gap ("copies"). Topics 11 (one-to-one), 12 (one-to-many), 13 (many-to-many) and 14 (why learn this; theory vs design) taught and Passed; topic 13 needed a retry after calling Customers–Orders one-to-one. The many-to-many opening-question mistake is cleared. All 14 topics are now passed. Chapter test of 12 mixed questions set; answers pending. One new mistake logged. Next: chapter test, then harder problems, explain-back and write-up; the chapter 1 review dates start once it is finished. |
| 23 Dec 2026 | Chapter 1, topics 6–10. Topic 1 recall half right (retest next session). Topic 6 (columns): 2 of 3 right first time, retry right, so Passed. Topics 7 (rows), 8 (primary keys) and 9 (foreign keys) taught and Passed, all questions right first time; this also cleared two opening-question mistakes (row order, one order with many products). Topic 10 (views) taught; its three check questions are set and unanswered. The learner asked why chapter 1 covers keys and views before they are studied in depth: chapter 1 gives definitions only; keys deepen in ch 2, joins in ch 8–9, NULL in ch 5–6. One new mistake logged. Next: topic 1 recall, topic 10 check questions, then topics 11–13 (relationships) and 14. |
| 22 Dec 2026 | Chapter 1. Warm-up on topics 1–2: topic 2 Retained, topic 1 missed (retest next session). Topic 3 questions: 0 of 3 first time, including the "relational = linked" misconception again; retries and a fill-in right, so Passed. Topic 4 (RDBMS history) taught and Passed. Topic 5 (tables) taught and Passed, with all three questions right first time. Topic 6 (columns) taught; its three check questions are set and unanswered. The learner asked how relational, columnar and NoSQL databases differ; added to the notes as "Beyond the book" under topic 3. Three new mistakes logged. Next: topic 1 recall question, topic 6 check questions, then topic 7 (rows). |
| 14 Dec 2026 | Chapter 1, topics 1–3. Topic 1 check questions: 1 of 3 right first time (wrongly called a photo dump a database, and said sales are not recorded); two retry questions right, so Passed. Topic 2 (operational vs analytical) taught: 2 of 3 right, the third right on retry, so Passed. Topic 3 (origin of the relational model and what "relational" means) taught; its three check questions are set and unanswered. Two new mistakes logged. Next: answer the topic 3 check questions, then teach topic 4 (database management systems and how they evolved). |
| 11 Dec 2026 (second sitting) | First session in Claude Code. Chapter 1 opening questions answered and corrected: 1 correct, 5 partly or mostly right, 1 not yet (the meaning of "relational"). Six new mistakes logged. Topic 1 (what a database is) taught; its three check questions are set and unanswered. Prompt suggestions turned off in VS Code because the grey suggested text could show likely answers. Next: answer the topic 1 check questions, then teach topic 2 (operational and analytical databases). |
| 11 Dec 2026 | The learner found reading the book too theory-heavy. Agreed that Claude teaches each chapter topic by topic from the book, with questions after every topic, an eight-step chapter loop, four topic statuses and one tab per chapter nested under its part. The notes must be complete enough to revise and teach from alone. Chapters 1–3 are taught, not skipped. Chapter 1 started: 14 topics listed and seven opening questions set; answers pending. The log was exported to Markdown files in this folder for use with Claude Code in VS Code. |
| 6 Dec 2026 | Book loaded and read by Claude. Study method and proposed pace agreed. Ten-question diagnostic set and marked: 2 correct, 2 partly correct, 6 not yet. Agreed that the log doubles as teaching notes, with a Markdown backup after each chapter. Notes dataset built, checked and added in its own tab. Next: quick pass of chapters 1–3, then the chapter 4 pre-test. |

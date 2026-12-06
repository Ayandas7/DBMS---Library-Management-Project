# Group 3: Library Management System

> **Project / course details to complete:** replace the bracketed fields below with your group's confirmed information.

| Detail | Information |
|---|---|
| Course / section | [Enter course and section] |
| Instructor | [Enter instructor name] |
| Group members and student IDs | [Enter member names and IDs] |
| Submission date | [Enter date] |

## Project overview

The Library Management System organizes a library's catalogue and supports day-to-day lending. The database tracks books, authors, publishers, individual copies, members, and borrowing transactions. A web application built with React and FastAPI provides book browsing, member login, borrowing, returns, and member borrowing-history screens.

### Objectives

- Organize book, author, publisher, copy, and member data in a relational database.
- Record borrowing and return activity for individual copies.
- Show book availability and member borrowing history.
- Identify overdue loans and calculate an outstanding late fee.
- Provide a web interface for common member operations.

## Functional requirements

The project is intended to support:

1. Book details, including ISBN, title, category/genre, and publication year.
2. Author and publisher records.
3. Library member records.
4. Individual copies and their availability.
5. Borrowing transactions and return dates.
6. Overdue-loan and fine information.
7. Currently borrowed books for a member.
8. Frequently borrowed books.
9. Member-wise borrowing histories.

**Confirm before submission:** [List any requirements that are not yet implemented or demonstrated.]

## Database design

### ER diagram

The diagram below reflects the relationships represented by the current SQL schema. Update it if the schema changes.

```mermaid
erDiagram
    PUBLISHER ||--o{ BOOKS : publishes
    BOOKS ||--o{ BOOKS_STOCK : has_copies
    BOOKS ||--o{ BOOK_AUTHOR : credited_in
    AUTHOR ||--o{ BOOK_AUTHOR : writes
    BOOKS_STOCK ||--o{ Transaction : loaned_in
    USERS ||--o{ Transaction : borrows
```

### Relational schema

| Relation | Primary key | Foreign keys / purpose |
|---|---|---|
| `PUBLISHER` | `PUBLISHER_ID` | Publisher details |
| `AUTHOR` | `AUTHOR_ID` | Author details |
| `BOOKS` | `ISBN` | `PUBLISHER_ID` references `PUBLISHER`; catalogue details |
| `BOOK_AUTHOR` | (`ISBN`, `Author_ID`) | Joins books and authors; supports multiple authors per book |
| `BOOKS_STOCK` | `BOOK_ID` | `ISBN` references `BOOKS`; one row per physical copy |
| `USERS` | `USER_ID` | Library member details |
| `Transaction` | `Transaction_ID` | `BOOK_ID` references `BOOKS_STOCK`; `USER_ID` references `USERS`; loan and return dates |

### Keys and normalization

- Primary keys uniquely identify rows. `BOOK_AUTHOR` uses a composite primary key so the same author-book pair cannot be recorded twice.
- Foreign keys link related records and help prevent orphaned books, copies, authors, or transactions.
- The design separates publishers, authors, books, members, physical copies, and loans into relations. The `BOOK_AUTHOR` junction relation resolves the many-to-many relationship between books and authors.
- **1NF:** Attributes are stored as individual values; author-book links are represented as separate rows rather than a list in a book field.
- **2NF:** In `BOOK_AUTHOR`, the author/book association depends on the complete composite key. Other relations use single-column primary keys.
- **3NF:** Descriptive attributes are stored with their corresponding entity (for example, publisher details in `PUBLISHER` rather than repeated per book), avoiding transitive dependencies in the intended design.
- **Normalization notes / exceptions to discuss:** [Record any known denormalized fields or schema changes here.]

## Implementation

### Technology

- Database: MySQL 8.4
- API: Python, FastAPI, and PyMySQL
- Frontend: React, Vite, and React Router
- Local orchestration: Docker Compose

### Repository structure

```text
project/
├── backup.sql                 # MySQL schema, sample data, and views
├── docker-compose.yml         # MySQL, API, and frontend services
├── backend/
│   ├── main.py                # FastAPI endpoints
│   └── requirements.txt
└── frontend/
    ├── package.json
    └── src/
```

### Run locally with Docker

Prerequisites: [Docker Desktop](https://www.docker.com/products/docker-desktop/) with Docker Compose enabled.

1. Open a terminal in the `project` directory.
2. Start the services:

   ```sh
   docker compose up --build -d
   ```

3. Import the sample schema and data into the newly created database. In Command Prompt:

   ```cmd
   docker compose exec -T mysql mysql -uroot -proot123 library_management < backup.sql
   ```

   From PowerShell, prefix that command with `cmd /c`.

   The database service creates an empty `library_management` database; the SQL dump is imported separately. The import is intended for a fresh database and contains `DROP TABLE` statements.

4. Open the application and API:

   - Web app: <http://localhost:8081>
   - FastAPI interactive documentation: <http://localhost:8000/docs>
   - MySQL from the host: `127.0.0.1:3307`

To stop the services, run `docker compose down`. To remove the database volume and its stored data, run `docker compose down -v` **only if you intentionally want to erase the local database**.

> **Local demo credentials:** The Compose file contains development database credentials. Do not use these credentials or the current authentication secret in a public or production deployment. Member login credentials for the sample data: [Confirm and enter the demo member ID/password, or state how to create a test account.]

### Database objects and operations

- **Views:** `BOOK_AVAILABILITY` reports available copies; `USER_BORROWED_BOOKS` provides member loan data and a calculated `LATE_FEE`.
- **Fine calculation in the current view:** the view uses 20 per overdue day for an active loan and returns 0 for returned loans. [Confirm currency and whether returned late loans should retain a fine.]
- **Indexes:** primary-key, unique, and foreign-key declarations in the table definitions create indexes used for identifying rows and joins. [Add any separately created indexes here, if applicable.]
- **Transactions:** the API commits borrow/return changes and rolls back when those operations fail. [Add the SQL transaction demonstration/query used in the report.]

## Example SQL queries

Run these in a MySQL client after importing `backup.sql`.

**Currently available copies**

```sql
SELECT ISBN, TITLE, AVAILABLE_COPIES
FROM BOOK_AVAILABILITY
ORDER BY TITLE;
```

**Current loans and outstanding late fees for one member**

```sql
SELECT USER_ID, Transaction_ID, BOOK_ID, Borrowed_Date,
       Return_by_date, Return_date, LATE_FEE
FROM USER_BORROWED_BOOKS
WHERE USER_ID = 2024394
  AND Return_date IS NULL;
```

`2024394` is a sample member ID from the dump; replace it with another `USER_ID` to inspect a different member.

**Most frequently borrowed books**

```sql
SELECT B.ISBN, B.Title, COUNT(T.Transaction_ID) AS borrow_count
FROM BOOKS AS B
JOIN BOOKS_STOCK AS BS ON BS.ISBN = B.ISBN
JOIN `Transaction` AS T ON T.BOOK_ID = BS.BOOK_ID
GROUP BY B.ISBN, B.Title
ORDER BY borrow_count DESC, B.Title;
```

**Member borrowing history**

```sql
SELECT U.USER_ID, U.First_Name, U.Last_Name, B.Title,
       T.Borrowed_Date, T.Return_by_date, T.Return_date
FROM USERS AS U
JOIN `Transaction` AS T ON T.USER_ID = U.USER_ID
JOIN BOOKS_STOCK AS BS ON BS.BOOK_ID = T.BOOK_ID
JOIN BOOKS AS B ON B.ISBN = BS.ISBN
WHERE U.USER_ID = 2024394
ORDER BY T.Borrowed_Date DESC;
```

### Query output and screenshots

Paste verified output from your database run and add screenshots before submission; results depend on the imported data and query date.

| Operation | Output / screenshot |
|---|---|
| Book availability | [Paste result or link screenshot] |
| Current loans and late fees | [Paste result or link screenshot] |
| Most frequently borrowed books | [Paste result or link screenshot] |
| Member borrowing history | [Paste result or link screenshot] |
| Borrow / return transaction | [Paste result or link screenshot] |
| Index or query-plan demonstration | [Paste result or link screenshot] |

## Project report checklist

- [ ] Project title and group information
- [ ] Introduction, overview, and objectives
- [ ] Functional requirements
- [ ] ER diagram and relational schema
- [ ] Primary-key and foreign-key explanations
- [ ] Normalization through 3NF
- [ ] Database implementation details
- [ ] SQL queries with verified outputs
- [ ] Views, indexes, and transaction explanation
- [ ] Screenshots of important database operations
- [ ] Conclusion

**Conclusion:** [Write a short summary of the completed system, outcomes, limitations, and possible future improvements.]

## Notes to complete

- [Confirm group names, IDs, course/section, instructor, and submission date.]
- [Confirm final ER diagram and whether it is also included in the report.]
- [Confirm demo credentials and replace any insecure development-only values before sharing the project.]
- [Add actual query outputs, screenshots, and any implementation gaps.]

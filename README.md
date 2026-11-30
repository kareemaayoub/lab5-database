# Lab 5 - Complex Queries in SQL

Introduction to Database Systems, Lab 5 (Part II).

## Team

| Name | ID | Group |
|------|----|-------|
| Kareem Mohamed Said Khalil Ayoub | 2304003 | 2 |
| Abdelrahman Waleed | 2304221 | 2 |

We did Part II. The website continues our Lab 4 site (register, login, to-do, books, authors and the Lab 4 search pages).

## Files

- `problem2_DDL.sql` - creates the `library` database with 7 tables. The new table `review` has a CHECK (rating 1 to 5), a UNIQUE (book_id, member_id) so a member reviews a book only once, and ON DELETE CASCADE on book_id. It also creates the view `book_details` (bonus).
- `problem2_DML.sql` - seed data: 4 authors, 3 publishers, 3 categories, 10 books, 5 members, 12 loans and 10 reviews.
- `problem2_Queries.sql` - the SQL of every new page (F2.1 to F2.6).
- `website/` - the website.

## How to run

1. Install Node.js and MySQL (8.0.31 or later, because of INTERSECT and EXCEPT). Check with:
```
mysql -u root -p -e "SELECT VERSION();"
```
2. Clone the repository and install the packages:
```
git clone <repository link>
cd lab5-database/website
npm install
```
3. Create the databases. Run these from the `lab5-database` folder, in this order:
```
mysql -u root -p < website/database/schema.sql
mysql -u root -p < problem2_DDL.sql
mysql -u root -p < problem2_DML.sql
```
4. In the `website` folder, copy `.env.example` to `.env` and put your own MySQL password:
```
PORT=3000
DB_HOST=localhost
DB_USER=root
DB_PASS=your_password
DB_NAME=registration
LIB_DB_NAME=library
SESSION_SECRET=any_long_random_text
```
5. Start the server from the `website` folder:
```
npm start
```
6. Open http://localhost:3000, register, log in, and use the links at the top.

To run the queries of the pages in the MySQL client: `mysql -u root -p < problem2_Queries.sql`

## New pages (Lab 5)

- **F2.1 Above average** (`/above-average`) - books that cost more than the average price, most expensive first, with the average in each row. Uses the `book_details` view.
- **F2.2 Never borrowed** (`/never-borrowed`) - books and members with no loan, with NOT EXISTS. They give the same rows as the LEFT JOIN queries of Lab 4.
- **F2.3 Best books** (`/best-books`) - the most expensive book of each category, and the books above the average price of their own category (correlated subqueries on `book_details`).
- **F2.4 Active members** (`/active-members`) - the average number of loans per member (members with 0 loans count too), the members above it, and the authors who have a borrowed book (EXISTS).
- **F2.5 Reviews** (`/reviews`) - every book with its number of reviews, average rating (0 if none) and a label (Excellent, Good, Fair, No review), and the books rated above the average of all ratings.
- **F2.6 Countries** (`/countries`) - author and publisher countries with UNION, INTERSECT and EXCEPT, and one list of author and member names with their type.

The Lab 4 pages are still there: Search, Catalogue, Reports, Loans, Most borrowed and Author report.

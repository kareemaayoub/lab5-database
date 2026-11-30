USE library;

-- F2.1 books that cost more than the average price, most expensive first
SELECT title, author, price, (SELECT AVG(price) FROM book) AS avg_price
FROM book_details
WHERE price > (SELECT AVG(price) FROM book)
ORDER BY price DESC;

-- F2.2 (a) books that were never borrowed
SELECT b.title
FROM book b
WHERE NOT EXISTS (SELECT * FROM loan l WHERE l.book_id = b.book_id);

-- F2.2 (b) members who never borrowed a book
SELECT m.name, m.email
FROM member m
WHERE NOT EXISTS (SELECT * FROM loan l WHERE l.member_id = m.member_id);

-- F2.2 check: the LEFT JOIN queries of Lab 4 give the same rows
SELECT b.title FROM book b LEFT JOIN loan l ON l.book_id = b.book_id WHERE l.loan_id IS NULL;
SELECT m.name, m.email FROM member m LEFT JOIN loan l ON l.member_id = m.member_id WHERE l.loan_id IS NULL;

-- F2.3 (a) the most expensive book of each category
SELECT d.category, d.title, d.price
FROM book_details d
WHERE d.price = (SELECT MAX(b.price) FROM book b WHERE b.category_id = d.category_id)
ORDER BY d.category;

-- F2.3 (b) books that cost more than the average price of their own category
SELECT d.title, d.category, d.price
FROM book_details d
WHERE d.price > (SELECT AVG(b.price) FROM book b WHERE b.category_id = d.category_id)
ORDER BY d.category, d.price DESC;

-- F2.4 (a) average number of loans per member (members with 0 loans count too)
SELECT AVG(loans) AS avg_loans
FROM (SELECT m.member_id, COUNT(l.loan_id) AS loans
      FROM member m LEFT JOIN loan l ON l.member_id = m.member_id
      GROUP BY m.member_id) t;

-- F2.4 (a) members who have more loans than this average
SELECT m.name, COUNT(l.loan_id) AS loans
FROM member m LEFT JOIN loan l ON l.member_id = m.member_id
GROUP BY m.member_id, m.name
HAVING COUNT(l.loan_id) > (SELECT AVG(loans)
                           FROM (SELECT m2.member_id, COUNT(l2.loan_id) AS loans
                                 FROM member m2 LEFT JOIN loan l2 ON l2.member_id = m2.member_id
                                 GROUP BY m2.member_id) t)
ORDER BY loans DESC;

-- F2.4 (b) authors who have at least one book that was borrowed
SELECT a.name, a.country
FROM author a
WHERE EXISTS (SELECT * FROM book b JOIN loan l ON l.book_id = b.book_id
              WHERE b.author_id = a.author_id);

-- F2.5 (a) every book with its number of reviews, average rating and a label
SELECT b.title, COUNT(r.review_id) AS reviews,
       COALESCE(ROUND(AVG(r.rating), 2), 0) AS avg_rating,
       CASE
           WHEN COUNT(r.review_id) = 0 THEN 'No review'
           WHEN AVG(r.rating) >= 4.5 THEN 'Excellent'
           WHEN AVG(r.rating) >= 3.5 THEN 'Good'
           ELSE 'Fair'
       END AS label
FROM book b LEFT JOIN review r ON r.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY avg_rating DESC, b.title;

-- F2.5 (b) books whose average rating is higher than the average of all the ratings
SELECT b.title, ROUND(AVG(r.rating), 2) AS avg_rating
FROM book b JOIN review r ON r.book_id = b.book_id
GROUP BY b.book_id, b.title
HAVING AVG(r.rating) > (SELECT AVG(rating) FROM review)
ORDER BY avg_rating DESC;

-- F2.6 (a) countries of the authors and of the publishers, each one once
SELECT country FROM author
UNION
SELECT country FROM publisher
ORDER BY country;

-- F2.6 (b) countries that have both an author and a publisher
SELECT country FROM author
INTERSECT
SELECT country FROM publisher
ORDER BY country;

-- F2.6 (c) countries that have an author but no publisher
SELECT country FROM author
EXCEPT
SELECT country FROM publisher
ORDER BY country;

-- F2.6 (d) names of the authors and of the members in one list
SELECT name, 'Author' AS type FROM author
UNION
SELECT name, 'Member' AS type FROM member
ORDER BY name;

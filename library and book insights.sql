----- Most Borrowed Books
SELECT 
    b.book_id,
    b.title,
    COUNT(br.borrow_id) AS borrow_count
FROM Borrow_Records br
JOIN Books b ON br.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC
LIMIT 10;

---- Most Active Members
SELECT 
    m.member_id,
    m.name,
    COUNT(br.borrow_id) AS total_borrows
FROM Borrow_Records br
JOIN Members m ON br.member_id = m.member_id
GROUP BY m.member_id, m.name
ORDER BY total_borrows DESC
LIMIT 10;

----- Category-wise Popularity
SELECT 
    c.category_name,
    COUNT(br.borrow_id) AS total_borrows
FROM Borrow_Records br
JOIN Books b ON br.book_id = b.book_id
JOIN Categories c ON b.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_borrows DESC;

----- Average Borrow Duration
SELECT 
    AVG(DATEDIFF(return_date, borrow_date)) AS avg_borrow_days
FROM Borrow_Records
WHERE return_date IS NOT NULL;

---- Overdue Analysis
SELECT 
    COUNT(*) AS total_overdue,
    AVG(DATEDIFF(CURRENT_DATE, due_date)) AS avg_overdue_days
FROM Borrow_Records
WHERE return_date IS NULL
AND due_date < CURRENT_DATE;


---- Monthly Borrowing Trend
SELECT 
    DATE_FORMAT(borrow_date, '%Y-%m') AS month,
    COUNT(*) AS total_borrows
FROM Borrow_Records
GROUP BY month
ORDER BY month;

---- Top-Rated Books
SELECT 
    b.book_id,
    b.title,
    AVG(r.rating) AS avg_rating,
    COUNT(r.review_id) AS total_reviews
FROM Reviews r
JOIN Books b ON r.book_id = b.book_id
GROUP BY b.book_id, b.title
HAVING COUNT(r.review_id) >= 2
ORDER BY avg_rating DESC
LIMIT 10;
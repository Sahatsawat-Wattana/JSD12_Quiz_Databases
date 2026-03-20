-- Task 3: Staff Performance Review
-- At the end of the month, the owner wants to reward the hardest-working cashiers.
-- To decide fairly, they want to see how many orders each staff member has processed,
-- with the busiest staff member appearing at the top of the list.
--
-- Hint: Write a query to find the total number of orders processed by each staff member.
-- The result should show the staff member's full name (concatenated) and their total order count,
-- ordered by the count in descending order.

-- Bonus: The dataset is identical in the MongoDB database, meaning the same business insight can be retrieved.
-- Write the equivalent query for MongoDB. See query_task3_bonus.mongodb.js

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
-- Inner join on staff table and orders table by staff_id and then group by staff_id to use aggregate function count to count order id or count the numbers of orders and display as a concatenate strings  of first name and last name to get full name and then order by the the orer count in descending order to show the busiest first

SELECT CONCAT(s.first_name, ' ', s.last_name) AS full_name, COUNT(o.order_id) AS order_count
FROM Staff s
JOIN Orders o
ON s.staff_id = o.staff_id
GROUP BY s.staff_id
ORDER BY order_count DESC;
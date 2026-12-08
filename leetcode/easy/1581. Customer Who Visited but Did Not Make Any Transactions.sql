
-- LeetCode 1581: Customer Who Visited but Did Not Make Any Transactions
-- Difficulty: Easy
-- Concept: LEFT JOIN, IS NULL, GROUP BY, COUNT()
-- Approach: Join Visits with Transactions to find visits
-- where no transaction was made, then group by customer
-- and count the number of such visits.

SELECT v.customer_id,
       COUNT(v.visit_id) AS count_no_trans
FROM Visits v
LEFT JOIN Transactions t
    ON v.visit_id = t.visit_id
WHERE t.transaction_id IS NULL
GROUP BY v.customer_id;

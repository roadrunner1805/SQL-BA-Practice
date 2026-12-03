-- Schema: users(user_id, email, signup_date)
-- Prompt: Find all email addresses that appear more than once in the users table, along with the total count of times each duplicate email appears.

SELECT 
  email,
  COUNT(email) AS duplicate_emails
FROM users
GROUP BY email
HAVING COUNT(email) > 1;
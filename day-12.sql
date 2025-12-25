-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH ranking AS (
     SELECT sender_id,
            DATE_TRUNC('DAY', sent_at) AS sent_at,
            COUNT(message_id) AS count_messages,
            RANK() OVER(PARTITION BY DATE_TRUNC('DAY', sent_at) ORDER BY COUNT(message_id) DESC)
       FROM npn_messages
   GROUP BY sender_id, DATE_TRUNC('DAY', sent_at)
)

SELECT u.user_name,
       r.sent_at,
       r.count_messages
  FROM npn_users AS u
  JOIN ranking AS r 
       ON u.user_id = r.sender_id
 WHERE r.rank = 1;

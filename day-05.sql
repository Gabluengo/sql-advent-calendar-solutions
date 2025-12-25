-- SQL Advent Calendar - Day 5
-- Title: Elf Vacation Status
-- Difficulty: medium
--
-- Question:
-- Some elves took time off after the holiday rush, but not everyone has returned to work. List all elves by name, showing their return date. If they have not returned from vacation, list their return date as "Still resting".
--
-- Some elves took time off after the holiday rush, but not everyone has returned to work. List all elves by name, showing their return date. If they have not returned from vacation, list their return date as "Still resting".
--

-- Table Schema:
-- Table: elves
--   elf_id: INT
--   elf_name: VARCHAR
--
-- Table: vacations
--   elf_id: INT
--   start_date: DATE
--   return_date: DATE
--

-- My Solution:

WITH multiple_vac AS (
       SELECT elf_id,
              MAX(start_date) AS start_date,
              MAX(return_date) AS return_date
         FROM vacations
     GROUP BY elf_id
)

   SELECT elf_name,
          COALESCE(return_date::VARCHAR, 'Still resting') AS return_date
     FROM elves
LEFT JOIN multiple_vac USING(elf_id);

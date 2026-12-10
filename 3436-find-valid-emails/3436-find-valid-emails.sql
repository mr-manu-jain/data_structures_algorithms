SELECT user_id, email
FROM Users
WHERE email LIKE '[a-zA-Z0-9_]%@[a-zA-Z]%.com'   -- overall shape, ends with .com
  AND email NOT LIKE '%@%@%'                     -- no second @
  AND email NOT LIKE '%[^a-zA-Z0-9_]%@%'         -- no bad char before @
  AND email NOT LIKE '%@%[^a-zA-Z]%.com'         -- no non-letter between @ and .com
ORDER BY user_id;
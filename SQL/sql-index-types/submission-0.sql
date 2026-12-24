CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    name TEXT,
    email TEXT
);
-- Do not modify above this line. -- So basically we can create a hash function for search, or binary; but if we have lots of data we know that from COMP2521 HAsh function can be O(n) instead of O(logn) like a bst is 

CREATE INDEX email_idx ON users USING hash (email);

-- Do not modify below this line. --
SELECT indexdef
FROM pg_indexes
WHERE tablename = 'users';

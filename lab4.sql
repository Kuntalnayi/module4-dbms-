-- Lab 2.7: Create logins and users
CREATE LOGIN user1 WITH PASSWORD = 'User1@123';
CREATE USER user1 FOR LOGIN user1;

CREATE LOGIN user2 WITH PASSWORD = 'User2@123';
CREATE USER user2 FOR LOGIN user2;

-- Grant SELECT permission to user1
GRANT SELECT ON courses TO user1;


-- Lab 2.8: Revoke & Grant permissions
REVOKE INSERT ON courses FROM user1;
GRANT INSERT ON courses TO user2;



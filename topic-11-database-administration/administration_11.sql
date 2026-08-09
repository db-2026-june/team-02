-- This script creates roles and users for secure access to the restaurant database objects

-- The read-only role prevents accidental data modification.
-- The read-write role can modify data but cannot change the database structure.
-- Permissions are assigned through roles, which simplifies access management.
-- This structure follows the principle of least privilege and supports data integrity.


-- Remove general access from all database users.

REVOKE ALL PRIVILEGES
ON SCHEMA restaurant
FROM PUBLIC;

REVOKE ALL PRIVILEGES
ON ALL TABLES IN SCHEMA restaurant
FROM PUBLIC;

REVOKE ALL PRIVILEGES
ON ALL SEQUENCES IN SCHEMA restaurant
FROM PUBLIC;

-- Create group roles without login permissions.

CREATE ROLE restaurant_readonly_role;
CREATE ROLE restaurant_read_write_role;

-- Grant read-only access.

GRANT USAGE 
ON SCHEMA restaurant
TO restaurant_readonly_role;

-- Grant access to the schema for the read-write role.

GRANT USAGE
ON SCHEMA restaurant
TO restaurant_read_write_role;

-- Grant permission to read all existing tables.

GRANT SELECT
ON ALL TABLES IN SCHEMA restaurant
TO restaurant_readonly_role;

-- Allow the read-write role to use sequences

GRANT USAGE, SELECT ON ALL SEQUENCES 
IN SCHEMA restaurant
TO restaurant_read_write_role;

-- Grant data modification permissions.

GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA restaurant
TO restaurant_read_write_role;

-- Create users with login permissions.

--Passwords are included only for demonstration purposes

CREATE USER readonly_user
WITH PASSWORD 'passwordd123()';

CREATE USER read_write_user
WITH PASSWORD '12#PASSwd';

-- Assign each user to the appropriate role.

GRANT restaurant_readonly_role
TO readonly_user;

GRANT restaurant_read_write_role
TO read_write_user;

-- Verify granted table privileges.

SELECT grantee, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE table_schema = 'restaurant'
AND grantee IN ('restaurant_readonly_role', 'restaurant_read_write_role');

-- Optional cleanup after testing.

-- DROP USER IF EXISTS readonly_user;
-- DROP USER IF EXISTS read_write_user;
-- DROP OWNED BY restaurant_readonly_role;
-- DROP OWNED BY restaurant_read_write_role;
-- DROP ROLE IF EXISTS restaurant_readonly_role;
-- DROP ROLE IF EXISTS restaurant_read_write_role;


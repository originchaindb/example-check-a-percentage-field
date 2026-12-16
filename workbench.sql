-- Check a percentage field
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.tanks (id TEXT PRIMARY KEY, filled BIGINT);

INSERT INTO unishop.tanks VALUES ('Coral', 82), ('Reef', 105), ('Kelp', 0);

SELECT id, filled
FROM unishop.tanks
ORDER BY filled;

SELECT id, filled
FROM unishop.tanks
WHERE filled < 0 OR filled > 100;

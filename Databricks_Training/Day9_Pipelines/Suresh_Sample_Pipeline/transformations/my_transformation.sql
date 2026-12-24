-- Please edit the sample below

CREATE MATERIALIZED VIEW my_transformation AS
SELECT
    user_id,
    email,
    name,
    user_type
FROM samples.wanderbricks.users;
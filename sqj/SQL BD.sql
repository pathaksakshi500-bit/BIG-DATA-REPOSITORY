CREATE TABLE raw_daily_province (
    date TEXT,
    province TEXT,
    hotspots_snpp TEXT,
    hotspots_noaa20 TEXT,
    high_confidence_snpp TEXT,
    frp_sum_snpp TEXT
);

SELECT COUNT(*)
FROM raw_daily_province;


CREATE TABLE clean_daily_province AS
SELECT
    CAST(date AS DATE) AS date,

    TRIM(province) AS province,

    CAST(
        NULLIF(TRIM(hotspots_snpp), '')
        AS INTEGER
    ) AS hotspots_snpp,

    CAST(
        NULLIF(TRIM(hotspots_noaa20), '')
        AS INTEGER
    ) AS hotspots_noaa20,

    CAST(
        NULLIF(TRIM(high_confidence_snpp), '')
        AS INTEGER
    ) AS high_confidence_snpp,

    CAST(
        NULLIF(TRIM(frp_sum_snpp), '')
        AS NUMERIC
    ) AS frp_sum_snpp

FROM raw_daily_province;


SELECT *
FROM clean_daily_province
LIMIT 10;



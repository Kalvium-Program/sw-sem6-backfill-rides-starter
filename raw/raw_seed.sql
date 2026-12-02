CREATE SCHEMA raw;

-- Every ride we received. Each delivery is one batch for one New York date.
-- When the operator corrects a date, it sends the COMPLETE date again as a new batch.
CREATE TABLE raw.rides (
    ride_id     text,
    started_at  text,        -- UTC
    ended_at    text,        -- UTC
    batch_id    integer
);

-- Batch 1: 10 March (New York date)
INSERT INTO raw.rides VALUES
 ('R-9001', '2026-03-10T12:05:00Z', '2026-03-10T12:21:00Z', 1),
 ('R-9002', '2026-03-10T15:40:00Z', '2026-03-10T16:02:00Z', 1),
 ('R-9003', '2026-03-10T19:15:00Z', '2026-03-10T19:33:00Z', 1),
 ('R-9004', '2026-03-11T01:30:00Z', '2026-03-11T01:52:00Z', 1);

-- Batch 2: 11 March
INSERT INTO raw.rides VALUES
 ('R-9101', '2026-03-11T12:10:00Z', '2026-03-11T12:34:00Z', 2),
 ('R-9102', '2026-03-11T13:00:00Z', '2026-03-11T13:01:00Z', 2),
 ('R-9103', '2026-03-11T16:20:00Z', '2026-03-11T16:45:00Z', 2),
 ('R-9104', '2026-03-11T18:05:00Z', '2026-03-11T18:30:00Z', 2),
 ('R-9105', '2026-03-11T21:50:00Z', '2026-03-11T22:08:00Z', 2);

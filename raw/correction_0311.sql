-- The operator re-issues the COMPLETE 11 March slice.
-- R-9102 was a staff test ride (1 minute) and is removed.
-- R-9104 docked late: its end time is corrected from 18:30 to 18:52.
INSERT INTO raw.rides VALUES
 ('R-9101', '2026-03-11T12:10:00Z', '2026-03-11T12:34:00Z', 4),
 ('R-9103', '2026-03-11T16:20:00Z', '2026-03-11T16:45:00Z', 4),
 ('R-9104', '2026-03-11T18:05:00Z', '2026-03-11T18:52:00Z', 4),
 ('R-9105', '2026-03-11T21:50:00Z', '2026-03-11T22:08:00Z', 4);

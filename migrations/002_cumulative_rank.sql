-- ═══════════════════════════════════════════════════════════════
-- Migration 002 — official Round 1 + Round 2 combined national rank
-- Adds one empty column to scores. It is filled in on the Round 2 row
-- (Data Entry → R2 → Show Rankings → "Cum Natl" column).
-- NON-DESTRUCTIVE. Paste into the D1 console ONCE.
-- If it says "duplicate column name", it already ran — nothing to do.
-- ═══════════════════════════════════════════════════════════════

ALTER TABLE scores ADD COLUMN cum_natl_rank REAL;

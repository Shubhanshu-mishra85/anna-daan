
-- Anna Daan database schema (Run this in Supabase > SQL Editor)

CREATE TABLE IF NOT EXISTS posts (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    place TEXT NOT NULL CHECK (char_length(place) BETWEEN 2 AND 60),
    type TEXT NOT NULL CHECK (type IN ('veg', 'nv')),
    plates INT NOT NULL CHECK (plates BETWEEN 1 AND 2000),
    made_at TIMESTAMPTZ NOT NULL,
    phone TEXT NOT NULL CHECK (phone ~ '^[0-9]{10}$'),
    claimed BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Index for quickly retrieving the latest posts
CREATE INDEX IF NOT EXISTS posts_made_at_idx
ON posts (made_at DESC);

-- Row Level Security: Allow users to read, add, and claim posts
ALTER TABLE posts ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "read" ON posts;
DROP POLICY IF EXISTS "add" ON posts;
DROP POLICY IF EXISTS "claim" ON posts;

CREATE POLICY "read" ON posts
FOR SELECT USING (TRUE);

CREATE POLICY "add" ON posts
FOR INSERT WITH CHECK (TRUE);

CREATE POLICY "claim" ON posts
FOR UPDATE USING (TRUE) WITH CHECK (TRUE);

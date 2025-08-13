CREATE EXTENSION IF NOT EXISTS vector;

CREATE TABLE documents (
  doc_id UUID PRIMARY KEY,
  title TEXT NOT NULL,
  language TEXT NOT NULL,
  region TEXT[] NOT NULL,
  crop TEXT[],
  topics TEXT[],
  source JSONB,          -- {name,url,published_date}
  licensing TEXT,
  enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE chunks (
  chunk_id UUID PRIMARY KEY,
  doc_id UUID REFERENCES documents(doc_id) ON DELETE CASCADE,
  text TEXT NOT NULL,
  metadata JSONB,        -- {section, page, ...}
  embedding VECTOR(1536) -- adjust to your embed model
);

CREATE INDEX ON chunks USING ivfflat (embedding vector_cosine_ops) WITH (lists = 100);
CREATE INDEX ON chunks USING GIN ((metadata->'region'));
CREATE INDEX ON documents USING GIN (region);

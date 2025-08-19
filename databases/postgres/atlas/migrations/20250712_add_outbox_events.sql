-- Add outbox_events table for transactional messaging pattern
-- This table stores events to be published via Debezium CDC

CREATE TABLE IF NOT EXISTS dag.outbox_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    aggregate_id VARCHAR(255) NOT NULL,
    event_type VARCHAR(255) NOT NULL,
    event_data BYTEA NOT NULL,  -- Protobuf serialized data
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NOT NULL,
    processed_at TIMESTAMPTZ NULL
);

-- Index for Debezium CDC processing
CREATE INDEX IF NOT EXISTS idx_outbox_events_created_at ON dag.outbox_events (created_at);
CREATE INDEX IF NOT EXISTS idx_outbox_events_processed_at ON dag.outbox_events (processed_at);
CREATE INDEX IF NOT EXISTS idx_outbox_events_event_type ON dag.outbox_events (event_type);
CREATE INDEX IF NOT EXISTS idx_outbox_events_aggregate_id ON dag.outbox_events (aggregate_id);

-- Enable logical replication for Debezium
-- This must be configured at the database level
-- ALTER SYSTEM SET wal_level = logical;
-- ALTER SYSTEM SET max_replication_slots = 10;
-- ALTER SYSTEM SET max_wal_senders = 10;

-- Create publication for Debezium (will be created by Debezium connector automatically)
-- CREATE PUBLICATION debezium_outbox FOR TABLE dag.outbox_events;
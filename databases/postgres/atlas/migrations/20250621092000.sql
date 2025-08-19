CREATE SCHEMA dag AUTHORIZATION dag_user;

SET search_path = 'dag';

-- dag.users definition

-- Drop table

-- DROP TABLE users;

CREATE TABLE users
(
    id           bigserial                             NOT NULL,
    project_id   int8                                  NOT NULL,
    anonymous_id varchar(255)                          NULL,
    external_id  varchar(255)                          NULL,
    email        varchar(255)                          NULL,
    phone        varchar(64)                           NULL,
    "data"       json                                  NULL,
    devices      json                                  NULL,
    timezone     varchar(50)                           NULL,
    locale       varchar(255)                          NULL,
    created_at   timestamptz DEFAULT CURRENT_TIMESTAMP NULL,
    updated_at   timestamptz DEFAULT CURRENT_TIMESTAMP NULL,
    CONSTRAINT idx_30208_primary PRIMARY KEY (id)
);
CREATE INDEX idx_30208_users_anonymous_id_index ON dag.users USING btree (anonymous_id);
CREATE INDEX idx_30208_users_email_index ON dag.users USING btree (email);
CREATE INDEX idx_30208_users_external_id_index ON dag.users USING btree (external_id);
CREATE INDEX idx_30208_users_phone_index ON dag.users USING btree (phone);
CREATE UNIQUE INDEX idx_30208_users_project_id_anonymous_id_unique ON dag.users USING btree (project_id, anonymous_id);
CREATE UNIQUE INDEX idx_30208_users_project_id_external_id_unique ON dag.users USING btree (project_id, external_id);
CREATE INDEX idx_30208_users_project_id_index ON dag.users USING btree (project_id);
CREATE INDEX idx_30208_users_updated_at_index ON dag.users USING btree (updated_at);

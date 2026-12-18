CREATE TABLE user_account (
    id                    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    login_id              VARCHAR(50)  NOT NULL UNIQUE,
    password_hash         VARCHAR(100) NOT NULL,
    role                  VARCHAR(20)  NOT NULL
                          CHECK (role IN ('ADMIN', 'TEACHER', 'STUDENT')),
    active                BOOLEAN      NOT NULL DEFAULT TRUE,
    must_change_password  BOOLEAN      NOT NULL DEFAULT TRUE,
    failed_attempts       INTEGER      NOT NULL DEFAULT 0,
    locked_until          TIMESTAMPTZ,
    created_at            TIMESTAMPTZ  NOT NULL DEFAULT now()
);
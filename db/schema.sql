CREATE TABLE IF NOT EXISTS users (
  id            BIGSERIAL PRIMARY KEY,
  username      TEXT NOT NULL UNIQUE,
  password_hash TEXT NOT NULL,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS quizzes (
  id          TEXT PRIMARY KEY,
  name        TEXT NOT NULL,
  description TEXT NOT NULL,
  icon        TEXT NOT NULL,
  sort_order  INT  NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS questions (
  id            TEXT PRIMARY KEY,
  quiz_id       TEXT NOT NULL REFERENCES quizzes(id) ON DELETE CASCADE,
  prompt        TEXT NOT NULL,
  options       JSONB NOT NULL,
  correct_index INT  NOT NULL,
  position      INT  NOT NULL DEFAULT 0
);

CREATE INDEX IF NOT EXISTS questions_quiz_id_idx ON questions(quiz_id);

CREATE TABLE IF NOT EXISTS results (
  id         BIGSERIAL PRIMARY KEY,
  user_id    BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  quiz_id    TEXT   NOT NULL REFERENCES quizzes(id) ON DELETE CASCADE,
  score      INT    NOT NULL,
  total      INT    NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS results_user_id_idx ON results(user_id);
CREATE INDEX IF NOT EXISTS results_quiz_id_idx ON results(quiz_id);

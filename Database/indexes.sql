-- ============================================================
-- INDEXES FOR FOOTBALL TRAINING CENTER DATABASE
-- ============================================================
use football_training;
-- ============================================================
-- 1️⃣ Facility (InnoDB, BTREE indexes)
-- ============================================================


-- ============================================================
-- 2️⃣ Coach (MEMORY table for hash indexes)
-- ============================================================
DROP TABLE IF EXISTS Coach_Memory;

CREATE TABLE Coach_Memory (
    coach_id INT PRIMARY KEY,
    name VARCHAR(100),
    role VARCHAR(50)
) ENGINE=MEMORY;

CREATE INDEX idx_coach_name_hash ON Coach_Memory(name) USING HASH;
CREATE INDEX idx_coach_role_hash ON Coach_Memory(role) USING HASH;

-- Populate MEMORY table
INSERT INTO Coach_Memory (coach_id, name, role)
SELECT coach_id, name, role FROM Coach;

-- ============================================================
-- 3️⃣ Player (MEMORY table for hash indexes)
-- ============================================================
DROP TABLE IF EXISTS Player_Memory;

CREATE TABLE Player_Memory (
    player_id INT PRIMARY KEY,
    name VARCHAR(100),
    position VARCHAR(50),
    nationality VARCHAR(50)
) ENGINE=MEMORY;

CREATE INDEX idx_player_name_hash ON Player_Memory(name) USING HASH;
CREATE INDEX idx_player_position_hash ON Player_Memory(position) USING HASH;
CREATE INDEX idx_player_nationality_hash ON Player_Memory(nationality) USING HASH;

-- Populate MEMORY table
INSERT INTO Player_Memory (player_id, name, position, nationality)
SELECT player_id, name, position, nationality FROM Player;

-- ============================================================
-- 4️⃣ Training Session (InnoDB, BTREE indexes)
-- ============================================================
CREATE INDEX idx_session_date ON Training_Session(date);


CREATE INDEX idx_session_coach_id ON Training_Session(coach_id);


CREATE INDEX idx_session_facility_id ON Training_Session(facility_id);

-- ============================================================
-- 5️⃣ Performance Record (InnoDB, BTREE indexes)
-- ============================================================

CREATE INDEX idx_perf_player_id ON Performance_Record(player_id);


CREATE INDEX idx_perf_session_id ON Performance_Record(session_id);


CREATE INDEX idx_perf_rating ON Performance_Record(rating);

-- ============================================================
-- 6️⃣ Medical Record (InnoDB, BTREE indexes)
-- ============================================================

CREATE INDEX idx_med_player_id ON Medical_Record(player_id);


CREATE INDEX idx_med_recovery_status ON Medical_Record(recovery_status);

-- ============================================================
-- 7️⃣ Participates_In (InnoDB, BTREE indexes)
-- ============================================================

CREATE INDEX idx_participates_player_id ON Participates_In(player_id);


CREATE INDEX idx_participates_session_id ON Participates_In(session_id);

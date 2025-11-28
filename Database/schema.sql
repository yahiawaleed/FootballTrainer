-- ============================================================
--  FOOTBALL TRAINING CENTER DATABASE SCHEMA
-- ============================================================

CREATE DATABASE football_training;
USE football_training;

/*-- Drop tables in correct order (for reruns)
DROP TABLE IF EXISTS Performance_Record;
DROP TABLE IF EXISTS Medical_Record;
DROP TABLE IF EXISTS Training_Session;
DROP TABLE IF EXISTS Participates_In;
DROP TABLE IF EXISTS Player;
DROP TABLE IF EXISTS Coach;
DROP TABLE IF EXISTS Facility;
*/
-- ============================================================
--  FACILITY
-- ============================================================
CREATE TABLE Facility (
    facility_id INT AUTO_INCREMENT PRIMARY KEY,
    number      INT NOT NULL,
    type        VARCHAR(50) NOT NULL,   -- e.g., Grass Pitch, Gym, Rehab Room
    capacity    INT NOT NULL
);

-- ============================================================
--  COACH
-- ============================================================
CREATE TABLE Coach (
    coach_id INT AUTO_INCREMENT PRIMARY KEY,
    name     VARCHAR(100) NOT NULL,
    age      INT,
    role     VARCHAR(50)  -- e.g., Head Coach, Fitness Coach
);

-- ============================================================
--  PLAYER
-- ============================================================
CREATE TABLE Player (
    player_id INT AUTO_INCREMENT PRIMARY KEY,
    name      VARCHAR(100) NOT NULL,
    age       INT,
    nationality VARCHAR(50),
    position  VARCHAR(50)
);

-- ============================================================
--  TRAINING SESSION
-- ============================================================
CREATE TABLE Training_Session (
    session_id  INT AUTO_INCREMENT PRIMARY KEY,
    date        DATE NOT NULL,
    time        TIME NOT NULL,
    focus       VARCHAR(100),

    coach_id    INT,
    facility_id INT,

    FOREIGN KEY (coach_id) REFERENCES Coach(coach_id) ON DELETE CASCADE,
    FOREIGN KEY (facility_id) REFERENCES Facility(facility_id) ON DELETE CASCADE
);

-- ============================================================
--  PERFORMANCE RECORD
-- ============================================================
CREATE TABLE Performance_Record (
    record_id  INT AUTO_INCREMENT PRIMARY KEY,
    player_id  INT NOT NULL,
    session_id INT NOT NULL,
    rating     INT CHECK (rating BETWEEN 1 AND 10),
    comments   TEXT,

    FOREIGN KEY (player_id) REFERENCES Player(player_id) ON DELETE CASCADE,
    FOREIGN KEY (session_id) REFERENCES Training_Session(session_id) ON DELETE CASCADE
);

-- ============================================================
--  MEDICAL RECORD
-- ============================================================
CREATE TABLE Medical_Record (
    medical_record_id INT AUTO_INCREMENT PRIMARY KEY,
    player_id         INT NOT NULL,
    injury_type       VARCHAR(100) NOT NULL,
    diagnosis_date    DATE NOT NULL,
    recovery_status   VARCHAR(100),

    FOREIGN KEY (player_id) REFERENCES Player(player_id) ON DELETE CASCADE
);

-- ============================================================
--  PARTICIPATION (Many-to-Many)
-- ============================================================
CREATE TABLE Participates_In (
    player_id  INT NOT NULL,
    session_id INT NOT NULL,

    PRIMARY KEY (player_id, session_id),

    FOREIGN KEY (player_id) REFERENCES Player(player_id) ON DELETE CASCADE,
    FOREIGN KEY (session_id) REFERENCES Training_Session(session_id) ON DELETE CASCADE
);



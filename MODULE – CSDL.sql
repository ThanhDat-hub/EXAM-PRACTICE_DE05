CREATE DATABASE ESportsManagement;
USE ESportsManagement;

CREATE TABLE Team (
    team_id VARCHAR(10) PRIMARY KEY,
    name VARCHAR(100),
    country VARCHAR(50),
    owner VARCHAR(100),
    founded_year INT
);

CREATE TABLE Player (
    player_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100),
    nickname VARCHAR(50),
    position VARCHAR(50),
    salary DECIMAL(15,2),
    team_id VARCHAR(10),
    FOREIGN KEY (team_id) REFERENCES Team(team_id)
);

CREATE TABLE Matchs (
    match_id VARCHAR(10) PRIMARY KEY,
    start_time DATETIME,
    result VARCHAR(20)
);

CREATE TABLE Match_Statistic (
    match_id VARCHAR(10),
    player_id VARCHAR(10),
    kills INT,
    deaths INT,
    assists INT,
    PRIMARY KEY (match_id, player_id),
    FOREIGN KEY (match_id) REFERENCES Matchs(match_id),
    FOREIGN KEY (player_id) REFERENCES Player(player_id)
);

ALTER TABLE Matchs ADD GiaiThuong DECIMAL(15,2);
ALTER TABLE Team CHANGE country KhuVuc VARCHAR(50);

DROP TABLE Match_Statistic;
DROP TABLE Matchs;

INSERT INTO Team VALUES
('T01', 'GAM Esports', 'Vietnam', 'Owner A', 2014),
('T02', 'Saigon Buffalo', 'Vietnam', 'Owner B', 2016),
('T03', 'T1', 'Korea', 'Owner C', 2012),
('T04', 'G2 Esports', 'Europe', 'Owner D', 2015),
('T05', 'Cloud9', 'USA', NULL, 2013);

INSERT INTO Player VALUES
('P01', 'Nguyen Van A', 'Levi', 'Jungler', 100000000, 'T01'),
('P02', 'Tran Van B', 'Froggy', 'Mid', 80000000, 'T02'),
('P03', 'Lee Sang Hyeok', 'Faker', 'Mid', 200000000, 'T03'),
('P04', 'Nguyen Thi D', 'Caps', 'Mid', 150000000, 'T04'),
('P05', 'Pham Thi E', 'Blaber', 'Jungler', 90000000, 'T05');

INSERT INTO Matchs VALUES
('MS_001', '2025-05-01 10:00:00', '2-1', 50000000),
('MS_002', '2025-05-02 11:00:00', '1-2', 60000000),
('MS_003', '2025-05-03 12:00:00', '2-0', 70000000),
('MS_004', '2025-05-04 13:00:00', '0-2', 80000000),
('MS_007', '2025-05-05 14:00:00', '2-1', 90000000);

INSERT INTO Match_Statistic VALUES
('MS_001', 'P01', 5, 2, 7),
('MS_001', 'P02', 3, 4, 6),
('MS_002', 'P03', 10, 1, 5),
('MS_003', 'P04', 6, 3, 8),
('MS_007', 'P05', 4, 2, 9);

UPDATE Player
SET salary = salary * 1.2
WHERE position = 'Jungler';

DELETE FROM Team
WHERE owner IS NULL;

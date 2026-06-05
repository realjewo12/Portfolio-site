CREATE DATABASE IF NOT EXISTS portfoliodb;
USE portfoliodb;

-- 1. Create the Projects table (Optimized with complete column definitions)
CREATE TABLE projects (
    project_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    category ENUM('Software Engineering', 'Data Science', 'Web Development', 'Mobile App Development'),
    description TEXT,
    github_link VARCHAR(255),
    completion_date DATE,
    status ENUM('Ongoing', 'Completed') DEFAULT 'Ongoing'
);

-- 2. Create the Skills table 
CREATE TABLE skills (
    skill_id INT AUTO_INCREMENT PRIMARY KEY,
    skill_name VARCHAR(50) UNIQUE NOT NULL,
    skill_type ENUM('Language', 'Framework', 'Tool', 'Hardware', 'Methodology')
);

-- 3. Create the Bridge Table (The Relationship)
CREATE TABLE project_skills (
    project_id INT,
    skill_id INT,
    PRIMARY KEY (project_id, skill_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE CASCADE,
    FOREIGN KEY (skill_id) REFERENCES skills(skill_id) ON DELETE CASCADE
);
    
-- 4. Populate Skills Table 
INSERT INTO skills (skill_name, skill_type) VALUES 
('Java', 'Language'),
('Swing/JavaFX', 'Framework'),
('MySQL', 'Tool'),
('JDBC', 'Tool'),
('Node.js', 'Language'),
('Express.js', 'Framework'),
('React', 'Framework'),
('SDLC Planning', 'Tool'),
('Git/GitHub', 'Tool'),
('JavaScript', 'Language'),
('SQL', 'Language'),
('HTML', 'Language'),
('CSS', 'Language'),
('Project Development', 'Methodology'),
('Agile/Scrum', 'Methodology');

-- 5. Populate Projects Table (With final 2027 target dates and status set at birth)
INSERT INTO projects (title, category, description, github_link, completion_date, status) VALUES 
('Tailor Workshop App', 'Software Engineering', 'A Java-based desktop application designed to manage client measurements and garment orders for tailoring businesses.', 'https://github.com/realjewo12/TailorWorkshopApp', '2027-12-31', 'Ongoing'),
('JDibena-site', 'Web Development', 'A data-driven portfolio website built with a Node.js backend and MySQL to showcase engineering and data science projects.', 'https://github.com/realjewo12/Portfolio-site', '2027-06-30', 'Ongoing');

-- 6. Linking Skills to Tailor Assistant (Project 1)
INSERT INTO project_skills (project_id, skill_id) VALUES 
(1, 1), (1, 2), (1, 3), (1, 4), (1, 9);

-- 7. Linking Skills to Portfolio Site (Project 2)
INSERT INTO project_skills (project_id, skill_id) VALUES 
(2, 5), (2, 6), (2, 3), (2, 8), (2, 9), (2, 10), (2, 11), (2, 12), (2, 13), (2, 14), (2, 15);
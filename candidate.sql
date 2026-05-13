-- =====================================================
-- CREATE DATABASE
-- =====================================================
CREATE DATABASE if not exists candidate;
USE candidate;

-- =====================================================
-- MASTER TABLES
-- =====================================================

CREATE TABLE if not exists tbl_cd_msalutation (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  salutation_id INT NOT NULL UNIQUE,
  value VARCHAR(50) NOT NULL UNIQUE,
  description VARCHAR(255),
  created_at DATETIME,
  updated_at DATETIME
);

CREATE TABLE if not exists tbl_cd_mskills (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  skill_id INT NOT NULL UNIQUE,
  name VARCHAR(100) NOT NULL UNIQUE,
  description VARCHAR(255),
  language_code VARCHAR(20) NOT NULL,
  language_name VARCHAR(100) NOT NULL,
  version VARCHAR(50),
  complexity VARCHAR(50),
  status VARCHAR(30),
  created_at DATETIME,
  updated_at DATETIME
);

CREATE TABLE if not exists tbl_cd_mlanguages (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  language_id INT NOT NULL UNIQUE,
  language_code VARCHAR(20) NOT NULL UNIQUE,
  language_name VARCHAR(100) NOT NULL UNIQUE,
  created_at DATETIME,
  updated_at DATETIME
);

CREATE TABLE if not exists tbl_cd_minterests (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  interest_id INT NOT NULL UNIQUE,
  name VARCHAR(150) NOT NULL UNIQUE,
  created_at DATETIME,
  updated_at DATETIME
);

CREATE TABLE if not exists tbl_cd_mcourses (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  course_id INT NOT NULL UNIQUE,
  course_name VARCHAR(150) NOT NULL,
  course_code VARCHAR(50) NOT NULL,
  specialization_name VARCHAR(150) NOT NULL,
  specialization_code VARCHAR(50) NOT NULL,
  created_at DATETIME,
  updated_at DATETIME,
  UNIQUE (course_code, specialization_code),
  UNIQUE (course_name, specialization_name)
);

CREATE TABLE if not exists tbl_cd_mcolleges (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  college_id INT NOT NULL UNIQUE,
  college_name VARCHAR(255) NOT NULL UNIQUE,

  spoc_name VARCHAR(150),
  spoc_phone VARCHAR(20),
  spoc_email VARCHAR(255),

  tpo_name VARCHAR(150),
  tpo_phone VARCHAR(20),
  tpo_email VARCHAR(255),

  student_coordinator_name VARCHAR(150),
  student_coordinator_phone VARCHAR(20),
  student_coordinator_email VARCHAR(255),

  reference_details TEXT,
  priority INT NOT NULL DEFAULT 5,

  created_at DATETIME,
  updated_at DATETIME
);

CREATE TABLE if not exists tbl_cd_mcertifications (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  certification_id INT NOT NULL UNIQUE,
  certification_name VARCHAR(255) NOT NULL,
  certification_code VARCHAR(100) NOT NULL,
  issuing_organization VARCHAR(255) NOT NULL,
  certification_type VARCHAR(100),
  mode VARCHAR(50),

  validity_period_value INT,
  validity_period_unit VARCHAR(20),
  is_lifetime BOOLEAN DEFAULT FALSE,

  created_at DATETIME,
  updated_at DATETIME,
  UNIQUE (certification_code),
  UNIQUE (certification_name, issuing_organization)
);

-- =====================================================
-- GEOGRAPHY MASTER
-- =====================================================

CREATE TABLE if not exists tbl_cd_mcountries (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  country_id INT NOT NULL UNIQUE,
  country_name VARCHAR(100) NOT NULL UNIQUE,
  country_code VARCHAR(5) NOT NULL UNIQUE,
  created_at DATETIME,
  updated_at DATETIME
);

CREATE TABLE if not exists tbl_cd_mstates (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  state_id INT NOT NULL UNIQUE,
  state_name VARCHAR(100) NOT NULL,
  state_code VARCHAR(10),
  country_id INT NOT NULL,
  created_at DATETIME,
  updated_at DATETIME,
  UNIQUE (state_name, country_id),
  FOREIGN KEY (country_id) REFERENCES tbl_cd_mcountries(country_id)
);

CREATE TABLE if not exists tbl_cd_mcities (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  city_id INT NOT NULL UNIQUE,
  city_name VARCHAR(100) NOT NULL,
  state_id INT NOT NULL,
  created_at DATETIME,
  updated_at DATETIME,
  UNIQUE (city_name, state_id),
  FOREIGN KEY (state_id) REFERENCES tbl_cd_mstates(state_id)
);

CREATE TABLE if not exists tbl_cd_mpincodes (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  pincode_id INT NOT NULL UNIQUE,
  pincode VARCHAR(20) NOT NULL UNIQUE,
  city_id INT NOT NULL,
  area_name VARCHAR(150),
  created_at DATETIME,
  updated_at DATETIME,
  FOREIGN KEY (city_id) REFERENCES tbl_cd_mcities(city_id)
);

-- =====================================================
-- ADDRESS
-- =====================================================

CREATE TABLE if not exists tb_cd_address (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  entity_type VARCHAR(50) NOT NULL,
  entity_id INT NOT NULL,

  address_line_1 VARCHAR(255) NOT NULL,
  address_line_2 VARCHAR(255),
  care_of VARCHAR(255),
  landmark VARCHAR(255),

  pincode_id INT NOT NULL,
  latitude DECIMAL(10,8),
  longitude DECIMAL(11,8),

  address_type VARCHAR(50) NOT NULL,
  address_expiry DATE,

  created_at DATETIME,
  updated_at DATETIME,

  FOREIGN KEY (pincode_id) REFERENCES tbl_cd_mpincodes(pincode_id)
);

-- =====================================================
-- STUDENT CORE
-- =====================================================

CREATE TABLE if not exists tb_cd_student (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL UNIQUE,
  salutation_id INT,

  first_name VARCHAR(100) NOT NULL,
  middle_name VARCHAR(100),
  last_name VARCHAR(100),

  email VARCHAR(255) NOT NULL UNIQUE,
  alt_email VARCHAR(255),

  contact_number VARCHAR(20) UNIQUE,
  alt_contact_number VARCHAR(20),

  linkedin_url VARCHAR(255),
  github_url VARCHAR(255),
  portfolio_url VARCHAR(255),

  resume_url VARCHAR(500),
  date_of_birth DATE,

  current_city VARCHAR(100),
  gender VARCHAR(20),
  user_type VARCHAR(100),

  is_active BOOLEAN DEFAULT TRUE,
  status VARCHAR(30) NOT NULL,

  created_at DATETIME,
  updated_at DATETIME,

  FOREIGN KEY (salutation_id)
    REFERENCES tbl_cd_msalutation(salutation_id)
);

-- =====================================================
-- EDUCATION
-- =====================================================

CREATE TABLE if not exists tb_cd_student_school (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  school_id INT NOT NULL UNIQUE,
  student_id INT NOT NULL,
  standard VARCHAR(50) NOT NULL,
  board VARCHAR(100),
  school_name VARCHAR(255),
  percentage DECIMAL(5,2) NOT NULL,
  passing_year INT,
  created_at DATETIME,
  updated_at DATETIME,
  FOREIGN KEY (student_id) REFERENCES tb_cd_student(student_id)
);

CREATE TABLE if not exists tb_cd_student_education (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  edu_id INT NOT NULL UNIQUE,
  student_id INT NOT NULL,
  college_id INT NOT NULL,
  course_id INT NOT NULL,
  start_year INT,
  end_year INT,
  cgpa DECIMAL(4,2),
  percentage DECIMAL(5,2),
  created_at DATETIME,
  updated_at DATETIME,
  FOREIGN KEY (student_id) REFERENCES tb_cd_student(student_id),
  FOREIGN KEY (college_id) REFERENCES tbl_cd_mcolleges(college_id),
  FOREIGN KEY (course_id) REFERENCES tbl_cd_mcourses(course_id)
);

-- =====================================================
-- SEMESTERS / SUBJECTS / MARKS
-- =====================================================

CREATE TABLE if not exists tb_cd_msemester (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  semester_id INT NOT NULL UNIQUE,
  course_id INT NOT NULL,
  semester_number INT NOT NULL,
  semester_name VARCHAR(50),
  created_at DATETIME,
  updated_at DATETIME,
  UNIQUE (course_id, semester_number),
  FOREIGN KEY (course_id) REFERENCES tbl_cd_mcourses(course_id)
);

CREATE TABLE if not exists tbl_cd_msubjects (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  subject_id INT NOT NULL UNIQUE,
  subject_code VARCHAR(50) NOT NULL UNIQUE,
  subject_name VARCHAR(255) NOT NULL,
  created_at DATETIME,
  updated_at DATETIME
);

CREATE TABLE if not exists tb_cd_college_sem_subject (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  college_sem_subject_id INT NOT NULL UNIQUE,
  college_id INT NOT NULL,
  semester_id INT NOT NULL,
  subject_id INT NOT NULL,
  credits DECIMAL(3,1) NOT NULL,
  created_at DATETIME,
  updated_at DATETIME,
  UNIQUE (college_id, semester_id, subject_id),
  FOREIGN KEY (college_id) REFERENCES tbl_cd_mcolleges(college_id),
  FOREIGN KEY (semester_id) REFERENCES tb_cd_msemester(semester_id),
  FOREIGN KEY (subject_id) REFERENCES tbl_cd_msubjects(subject_id)
);

CREATE TABLE if not exists tb_cd_student_subject_marks (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  college_sem_subject_id INT NOT NULL,
  evaluation_type VARCHAR(20) NOT NULL,
  marks_obtained DECIMAL(5,2) NOT NULL,
  created_at DATETIME,
  updated_at DATETIME,
  UNIQUE (student_id, college_sem_subject_id),
  FOREIGN KEY (student_id) REFERENCES tb_cd_student(student_id),
  FOREIGN KEY (college_sem_subject_id)
    REFERENCES tb_cd_college_sem_subject(college_sem_subject_id)
);

-- =====================================================
-- WORK EXPERIENCE & PROJECTS
-- =====================================================

CREATE TABLE if not exists tb_cd_student_workexp (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  workexp_id INT NOT NULL UNIQUE,
  student_id INT NOT NULL,
  company_name VARCHAR(255) NOT NULL,
  company_location VARCHAR(150),
  designation VARCHAR(150),
  employment_type VARCHAR(50),
  start_date DATE NOT NULL,
  end_date DATE,
  is_current BOOLEAN DEFAULT FALSE,
  created_at DATETIME,
  updated_at DATETIME,
  FOREIGN KEY (student_id) REFERENCES tb_cd_student(student_id)
);

CREATE TABLE if not exists tb_cd_studentprojects (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  project_id INT NOT NULL UNIQUE,
  student_id INT NOT NULL,
  workexp_id INT,
  project_title VARCHAR(255) NOT NULL,
  project_description TEXT,
  achievements TEXT,
  project_start_date DATE,
  project_end_date DATE,
  created_at DATETIME,
  updated_at DATETIME,
  FOREIGN KEY (student_id) REFERENCES tb_cd_student(student_id),
  FOREIGN KEY (workexp_id) REFERENCES tb_cd_student_workexp(workexp_id)
);

-- =====================================================
-- MANY TO MANY
-- =====================================================

CREATE TABLE if not exists tb_cd_m2m_std_skill (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  skill_id INT NOT NULL,
  created_at DATETIME,
  updated_at DATETIME,
  UNIQUE (student_id, skill_id),
  FOREIGN KEY (student_id) REFERENCES tb_cd_student(student_id),
  FOREIGN KEY (skill_id) REFERENCES tbl_cd_mskills(skill_id)
);

CREATE TABLE if not exists tb_cd_m2m_std_lng (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  language_id INT NOT NULL,
  created_at DATETIME,
  updated_at DATETIME,
  UNIQUE (student_id, language_id),
  FOREIGN KEY (student_id) REFERENCES tb_cd_student(student_id),
  FOREIGN KEY (language_id) REFERENCES tbl_cd_mlanguages(language_id)
);

CREATE TABLE if not exists tb_cd_m2m_std_interest (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  interest_id INT NOT NULL,
  created_at DATETIME,
  updated_at DATETIME,
  UNIQUE (student_id, interest_id),
  FOREIGN KEY (student_id) REFERENCES tb_cd_student(student_id),
  FOREIGN KEY (interest_id) REFERENCES tbl_cd_minterests(interest_id)
);

CREATE TABLE if not exists tb_cd_m2m_student_certification (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  certification_id INT NOT NULL,
  issue_date DATE,
  expiry_date DATE,
  certificate_url VARCHAR(500),
  credential_id VARCHAR(150),
  is_verified BOOLEAN DEFAULT FALSE,
  created_at DATETIME,
  updated_at DATETIME,
  UNIQUE (student_id, certification_id),
  FOREIGN KEY (student_id) REFERENCES tb_cd_student(student_id),
  FOREIGN KEY (certification_id) REFERENCES tbl_cd_mcertifications(certification_id)
);

CREATE TABLE if not exists tb_cd_m2m_studentproject_skill (
  row_id INT AUTO_INCREMENT PRIMARY KEY,
  project_id INT NOT NULL,
  skill_id INT NOT NULL,
  created_at DATETIME,
  updated_at DATETIME,
  UNIQUE (project_id, skill_id),
  FOREIGN KEY (project_id) REFERENCES tb_cd_studentprojects(project_id),
  FOREIGN KEY (skill_id) REFERENCES tbl_cd_mskills(skill_id)
);

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE tb_cd_student;
CREATE TABLE if not exists tb_cd_student (
  student_id INT AUTO_INCREMENT PRIMARY KEY,
  salutation_id INT,

  first_name VARCHAR(100) NOT NULL,
  middle_name VARCHAR(100),
  last_name VARCHAR(100),

  email VARCHAR(255) NOT NULL UNIQUE,
  alt_email VARCHAR(255),

  contact_number VARCHAR(20) UNIQUE,
  alt_contact_number VARCHAR(20),

  linkedin_url VARCHAR(255),
  github_url VARCHAR(255),
  portfolio_url VARCHAR(255),

  resume_url VARCHAR(500),
  date_of_birth DATE,

  current_city VARCHAR(100),
  gender VARCHAR(20),
  user_type VARCHAR(100),

  is_active BOOLEAN DEFAULT TRUE,
  status VARCHAR(30) NOT NULL,

  created_at DATETIME,
  updated_at DATETIME,

  FOREIGN KEY (salutation_id)
    REFERENCES tbl_cd_msalutation(salutation_id)
);
SET FOREIGN_KEY_CHECKS = 1;

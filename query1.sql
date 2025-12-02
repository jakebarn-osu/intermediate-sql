-- Write the query to create the 4 tables below.
DROP TABLE IF EXISTS `client`;

CREATE TABLE `client` (
    id int NOT NULL AUTO_INCREMENT,
    first_name varchar(255) NOT NULL,
    last_name varchar(255) NOT NULL,
    email varchar(255) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT client_fname_lname_uniq UNIQUE (first_name, last_name)
);

DROP TABLE IF EXISTS `employee`;

CREATE TABLE `employee` (
    id int NOT NULL AUTO_INCREMENT,
    first_name varchar(255) NOT NULL,
    last_name varchar(255) NOT NULL,
    `start_date` date NOT NULL,
    email varchar(255) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT employee_fname_lname_uniq UNIQUE (first_name, last_name)
);

DROP TABLE IF EXISTS `project`;

CREATE TABLE `project` (
    id int NOT NULL AUTO_INCREMENT,
    title varchar(255) NOT NULL,
    comments text,
    cid int,
    PRIMARY KEY (id),
    CONSTRAINT project_title_uniq UNIQUE (title),
    CONSTRAINT project_client_cid_fk FOREIGN KEY (cid) REFERENCES client (id)
);

DROP TABLE IF EXISTS `works_on`;

CREATE TABLE `works_on` (
    pid int,
    eid int,
    due_date date NOT NULL,
    PRIMARY KEY (eid, pid),
    FOREIGN KEY (pid) REFERENCES project (id),
    FOREIGN KEY (eid) REFERENCES employee (id)
);
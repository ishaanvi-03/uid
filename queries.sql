-- Create Tables

CREATE TABLE STUDENT (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    address VARCHAR(100),
    year INT
);

CREATE TABLE ROUTE (
    route_id INT PRIMARY KEY,
    name VARCHAR(50),
    start_point VARCHAR(50),
    end_point VARCHAR(50),
    total_distance INT
);

CREATE TABLE STOP (
    stop_id INT PRIMARY KEY,
    route_id INT,
    name VARCHAR(50),
    sequence_no INT,
    FOREIGN KEY (route_id) REFERENCES ROUTE(route_id)
);

CREATE TABLE PASS (
    pass_id INT PRIMARY KEY,
    student_id INT,
    route_id INT,
    stop_id INT,
    valid_from DATE,
    valid_to DATE,
    status VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES STUDENT(student_id),
    FOREIGN KEY (route_id) REFERENCES ROUTE(route_id),
    FOREIGN KEY (stop_id) REFERENCES STOP(stop_id)
);
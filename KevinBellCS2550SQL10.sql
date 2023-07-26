--Kevin Bell
--Dr. Robert Ball
--Computer Science 2550
--SQL
--Summer 2023
--Assignment 10

--1
INSERT INTO professor (
    professorid,
    firstname,
    lastname,
    streetaddress,
    city,
    state,
    zip,
    phone,
    hiredate
) VALUES (
    9999,
    'Waldo',
    'Wildcat',
    '1234 Stewart Stadium Way',
    'Ogden',
    'UT',
    84408,
    NULL,
    sysdate
);

--2
INSERT INTO sections (
    sectionid,
    courseid,
    sectionstartdate,
    locationid,
    professorid,
    capacity
) VALUES (
    20232012345,
    10521,
    TO_DATE('11-JAN-2023 09:30', 'DD-MON-YYYY HH24:MI'),
    8194,
    9999,
    30
);

--3


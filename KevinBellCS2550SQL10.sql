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
INSERT ALL INTO registration (
    studentid,
    sectionid,
    registrationdate,
    finalclassgrade
) VALUES (
    2551,
    20232012345,
    current_date,
    NULL
) INTO registration (
    studentid,
    sectionid,
    registrationdate,
    finalclassgrade
) VALUES (
    1664,
    20232012345,
    current_date,
    NULL
) INTO registration (
    studentid,
    sectionid,
    registrationdate,
    finalclassgrade
) VALUES (
    4252,
    20232012345,
    current_date,
    NULL
) INTO registration (
    studentid,
    sectionid,
    registrationdate,
    finalclassgrade
) VALUES (
    3564,
    20232012345,
    current_date,
    NULL
) INTO registration (
    studentid,
    sectionid,
    registrationdate,
    finalclassgrade
) VALUES (
    2474,
    20232012345,
    current_date,
    NULL
) INTO registration (
    studentid,
    sectionid,
    registrationdate,
    finalclassgrade
) VALUES (
    3954,
    20232012345,
    current_date,
    NULL
) INTO registration (
    studentid,
    sectionid,
    registrationdate,
    finalclassgrade
) VALUES (
    3743,
    20232012345,
    current_date,
    NULL
) INTO registration (
    studentid,
    sectionid,
    registrationdate,
    finalclassgrade
) VALUES (
    2024,
    20232012345,
    current_date,
    NULL
) SELECT
      *
  FROM
      dual;

--SELECT
--    s.studentid,
--    s.firstname,
--    s.lastname
--FROM
--         students s
--    JOIN registration r ON s.studentid = r.studentid
--WHERE
--    r.sectionid = 20232012345;

--4
--SELECT
--    studentid,
--    firstname,
--    lastname
--FROM
--    students
--WHERE
--        city = 'Aberdeen'
--    AND state = 'ID';

INSERT INTO registration (
    studentid,
    sectionid,
    registrationdate,
    finalclassgrade
)
    SELECT
        s.studentid,
        20232012345,
        sysdate,
        NULL
    FROM
        students s
    WHERE
            s.city = 'Aberdeen'
        AND s.state = 'ID';

--5
UPDATE professor
SET
    phone = '8016267025'
WHERE
    professorid = 9999;

--6
UPDATE students
SET
    tuitionbalance = 0
WHERE
        city = 'Cody'
    AND state = 'WY';

--7
UPDATE sections
SET
    capacity = 50
WHERE
    courseid IN (
        SELECT
            courseid
        FROM
            courses
        WHERE
                subjectcode = 'CS'
            AND coursenumber = '2550'
    );

--8
SELECT
    s.firstname,
    s.lastname,
    COUNT(r.sectionid) AS numsections
FROM
    students     s
    LEFT JOIN registration r ON s.studentid = r.studentid
    LEFT JOIN sections     sec ON r.sectionid = sec.sectionid
WHERE
        s.city = 'Rawlins'
    AND s.state = 'WY'
GROUP BY
    s.firstname,
    s.lastname
ORDER BY
    s.lastname,
    s.firstname;

--9
SELECT
    firstname,
    lastname,
    phone
FROM
    professor
WHERE
    professorid IN (
        SELECT
            professorid
        FROM
            sections
        WHERE
            courseid = (
                SELECT
                    courseid
                FROM
                    courses
                WHERE
                        subjectcode = 'CS'
                    AND coursenumber = '2550'
            )
    )
ORDER BY
    lastname,
    firstname;

--10
SELECT
    sec.courseid,
    sec.sectionid,
    loc.building,
    loc.room,
    COUNT(r.studentid) AS numstudents
FROM
         sections sec
    JOIN location     loc ON sec.locationid = loc.locationid
    LEFT JOIN registration r ON sec.sectionid = r.sectionid
WHERE
        sec.courseid = (
            SELECT
                courseid
            FROM
                courses
            WHERE
                    subjectcode = 'CS'
                AND coursenumber = '2550'
        )
    AND loc.building = 'TE'
GROUP BY
    sec.courseid,
    sec.sectionid,
    loc.building,
    loc.room
ORDER BY
    numstudents DESC,
    sec.sectionid;

--11
SELECT
    c.subjectcode      AS subj,
    c.coursenumber     AS cours,
    loc.building       AS bu,
    loc.room           AS room,
    sec.sectionid,
    COUNT(r.studentid) AS numstudents
FROM
         sections sec
    JOIN courses      c ON sec.courseid = c.courseid
    JOIN location     loc ON sec.locationid = loc.locationid
    LEFT JOIN registration r ON sec.sectionid = r.sectionid
WHERE
        loc.building = 'TE'
    AND loc.room = '103C'
GROUP BY
    c.subjectcode,
    c.coursenumber,
    loc.building,
    loc.room,
    sec.sectionid
HAVING
    COUNT(r.studentid) >= 9
ORDER BY
    numstudents DESC,
    c.subjectcode,
    c.coursenumber;

--12
SELECT DISTINCT
    p.professorid,
    p.firstname,
    p.lastname,
    c.subjectcode  AS subj,
    c.coursenumber AS cours
FROM
         professor p
    JOIN sections sec ON p.professorid = sec.professorid
    JOIN courses  c ON sec.courseid = c.courseid
WHERE
        sec.courseid = (
            SELECT
                courseid
            FROM
                courses
            WHERE
                    subjectcode = 'CS'
                AND coursenumber = '2550'
        )
    AND NOT EXISTS (
        SELECT
            1
        FROM
            sections s
        WHERE
                p.professorid = s.professorid
            AND s.courseid NOT IN (
                SELECT
                    courseid
                FROM
                    courses
                WHERE
                        subjectcode = 'CS'
                    AND coursenumber = '2550'
            )
    )
ORDER BY
    p.lastname,
    p.firstname;

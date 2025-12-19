1️⃣ CREATE TABLE (إنشاء الجداول)

student
CREATE TABLE student (
student_id INT AUTO_INCREMENT PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL
);

📌 كنستعملوه باش ننشئو table جديدة.

course
CREATE TABLE course (
course_id INT AUTO_INCREMENT PRIMARY KEY,
title VARCHAR(100) NOT NULL
);

student_course (N–N)
CREATE TABLE student_course (
student_id INT NOT NULL,
course_id INT NOT NULL,
PRIMARY KEY (student_id, course_id),
FOREIGN KEY (student_id) REFERENCES student(student_id),
FOREIGN KEY (course_id) REFERENCES course(course_id)
);

📌 Table وسطانية باش نحلّ علاقة N–N.

card (1–1)
CREATE TABLE card (
card_id INT AUTO_INCREMENT PRIMARY KEY,
student_id INT UNIQUE NOT NULL,
FOREIGN KEY (student_id) REFERENCES student(student_id)
);

2️⃣ INSERT INTO (إدخال البيانات)

INSERT INTO student (full_name, email)
VALUES ('Youssef El Amrani', 'youssef@gmail.com');


INSERT INTO course (title)
VALUES ('Database Basics'), ('Web Development');


INSERT INTO student_course (student_id, course_id)
VALUES (1, 1), (1, 2);

📌 نفس الطالب تسجّل فـ أكثر من course.

3️⃣ SELECT (جلب البيانات)

Select بسيط
SELECT * FROM studen

Select مع أعمدة محددة
SELECT full_name, email FROM student;

4️⃣ JOIN (ربط الجداول)

SELECT s.full_name, c.title AS course_title
FROM student s
JOIN student_course sc ON s.student_id = sc.student_id
JOIN course c ON c.course_id = sc.course_id;

📌

s = student

sc = student_course

c = course

كنربطو tables باش نخرجو data مجمّعة.

5️⃣ DESCRIBE (معرفة structure)

DESCRIBE student;
DESCRIBE course;

6️⃣ ALTER TABLE (تعديل الجداول)

إضافة عمود
ALTER TABLE student
ADD pass_word VARCHAR(100);

تعديل عمود (إزالة NOT NULL)
ALTER TABLE student
MODIFY pass_word VARCHAR(100);

📌 كتستعمل ملي يكون NOT NULL و بغيتي تحيدها.

تغيير اسم عمود
ALTER TABLE student
CHANGE pass_word password VARCHAR(100);

حذف عمود
ALTER TABLE student
DROP password;

7️⃣ RENAME TABLE (تغيير اسم table)

RENAME TABLE student_couse TO student_course;

📌 تصحيح خطأ فاسم table.

8️⃣ أخطاء مشهورة
Unknown column
📌 السبب: الاسم ما مطابقش table.

✔️ الحل:

DESCRIBE table_name;

✅ الخلاصة السريعة

CREATE TABLE → إنشاء

INSERT → إدخال

SELECT → عرض

JOIN → ربط

ALTER → تعديل

DESCRIBE → فحص

RENAME → تصحيح الاسم

📌 هاد الأوامر كافيين لأي project basic.
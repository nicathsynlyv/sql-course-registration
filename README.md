# Tələbələrin kurslara qeydiyyatı.MySQL layihəsi

- **Ad, soyad:** [Nicat Hüseynəliyev,Nihad Məmmədli,Coşqun Bəşirov]
- **İstifadə olunan DBMS:** MySQL 8

## Layihə haqqında
Universitetin "bir böyük cədvəl" şəklində saxlanan tələbə–kurs qeydiyyat məlumatı
normallaşdırılaraq (1NF → 2NF → 3NF) 6 cədvəlli relyasiya bazasına çevrilib:
`departments`, `instructors`, `courses`, `students`, `student_phones`, `enrollments`.

## Fayllar
| Fayl | Məzmun |
|------|--------|
| `normalization.pdf` | Hissə 1 — anomaliyalar, 1NF, 2NF, 3NF addımları |
| `er_diagram.png`    | Hissə 2 — ER diaqramı |
| `schema.sql`        | Hissə 3 — cədvəllərin yaradılması (PK, FK, NOT NULL, UNIQUE, CHECK) |
| `data.sql`          | Hissə 4 — nümunə məlumatlar |
| `queries.sql`       | Hissə 5 — Q1–Q12 sorğuları |

## Necə işlətmək
Fayllar **bu ardıcıllıqla** işə salınmalıdır: `schema.sql` → `data.sql` → `queries.sql`.

Komanda sətri ilə:
```bash
mysql -u root -p -e "CREATE DATABASE course_registration CHARACTER SET utf8mb4;"
mysql -u root -p --default-character-set=utf8mb4 course_registration < schema.sql
mysql -u root -p --default-character-set=utf8mb4 course_registration < data.sql
mysql -u root -p --default-character-set=utf8mb4 course_registration < queries.sql
```
MySQL Workbench ilə: yeni sxem yaradın, onu seçin, sonra hər faylı açıb eyni ardıcıllıqla icra edin.

`schema.sql` `DROP TABLE IF EXISTS` ilə başladığı üçün təkrar işə salmaq mümkündür
`utf8mb4` kodlaşdırması istifadə etmek lazimdir(Azərbaycan elifbasina gore).

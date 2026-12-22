# Tələbələrin kurslara qeydiyyatı - Qrup SQL layihəsi

**Qrup üzvləri:**  
- Bilal Haqverdiyev  
- Əlisəfa Pirhəsənov  
- Mətin Qurbanov  
- Aydın Tahirzadə  

**DBMS:** MySQL 8.0.16+

## Layihənin məzmunu

| Fayl | Təsvir |
|---|---|
| `normalization.pdf` | İlkin cədvəlin anomaliyaları və 1NF, 2NF, 3NF mərhələləri |
| `er_diagram.png` | Son 3NF modelinin ER diaqramı |
| `schema.sql` | Verilənlər bazasının və 6 cədvəlin yaradılması |
| `data.sql` | Nümunə məlumatlar: 4 fakültə, 6 müəllim, 15 tələbə, 10 kurs, 49 qeydiyyat |
| `queries.sql` | Q1-Q12 sorğuları (SELECT, JOIN, GROUP BY, HAVING, alt sorğu, UPDATE, DELETE) |

## İstifadə edilən fərziyyələr

- Tələbə və kurs üçün verilmiş təbii identifikatorlar (`student_id`, `course_code`) saxlanılıb.
- Müəllimlər üçün unikal `instructor_id`, fakültələr üçün `department_id` istifadə olunur.
- Kursun aid olduğu fakültə və müəllimin əsas fakültəsi ayrıca saxlanılır. Tapşırıqda kurs və müəllimin mütləq eyni fakültəyə aid olması şərti verilmədiyi üçün bu iki əlaqə qarışdırılmır.
- Semestr `Payız 2026` və `Yaz 2027` kimi saxlanılır. Beləliklə, tələbə eyni kursu başqa semestrdə yenidən götürə bilər.
- `ENG220` kursunun qeydiyyatı yoxdur; `S115` tələbəsinin isə heç bir qeydiyyatı yoxdur. `S101` və `S102` Payız 2026-da dörd kurs götürür.

## İşə salınma ardıcıllığı

MySQL serverində aşağıdakı ardıcıllıqla icra edin:

```bash
mysql -u root -p < schema.sql
mysql -u root -p < data.sql
mysql -u root -p < queries.sql
```

`schema.sql` verilənlər bazasını (`student_course_registration`) yaradır və mövcud cədvəlləri asılılıq ardıcıllığına uyğun silib yenidən qurur. `data.sql` nümunə məlumatları əlavə edir. `queries.sql` Q1-Q10 nəticə sorğularını, sonra isə Q11 UPDATE və Q12 DELETE əməliyyatlarını icra edir. Q11 və Q12 məlumatları dəyişdirdiyinə görə, sınağı təkrarlamaq istədikdə əvvəlcə `schema.sql`, sonra `data.sql` fayllarını yenidən işə salın.

ER diaqramında Students və Courses arasında çoxdan-çoxa (M:N) əlaqə Enrollments birləşdirici cədvəli ilə göstərilir; hər iki tərəfdən Enrollments-ə 1:N əlaqə qurulur.

## Tələblərlə uyğunluq

- Bütün cədvəllərdə PRIMARY KEY var.
- Bütün əlaqələr FOREIGN KEY ilə qorunur.
- `NOT NULL`, `UNIQUE` və `CHECK` məhdudiyyətləri istifadə olunur.
- `enrollments` cədvəlinin mürəkkəb PRIMARY KEY-i eyni tələbənin eyni kursa eyni semestrdə iki dəfə yazılmasına imkan vermir.
- Nümunə məlumatlarda iki fərqli semestr və tələb olunan minimum saylardan artıq qeydiyyat var.

## Git qeydi

Tapşırıq ən azı 6 mənalı commit-in ən azı 3 fərqli gündə edilməsini tələb edir. Commit tarixlərini saxtalaşdırmaq düzgün deyil. Bu qovluqdan GitHub repozitoriyası yaradarkən real iş mərhələlərinə uyğun commit edin; son tarixə qədər bir gündə yaradılan commit-lər 3 fərqli gün şərtini əvəz etmir.

GitHub repozitoriyasının linkini təqdim etməzdən əvvəl onu incognito pəncərədə açaraq müəllim üçün əlçatan olduğunu yoxlayın.

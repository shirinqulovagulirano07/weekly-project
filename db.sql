CREATE DATABASE najottalim;
\c najottalim






CREATE TABLE home_page (
  id BIGSERIAL PRIMARY KEY ,
  title VARCHAR(200) ,
  description TEXT 
);

CREATE TABLE courses (
  id BIGSERIAL PRIMARY KEY,
  name VARCHAR(100) ,
  description TEXT ,
  duration VARCHAR(50) ,
  price INT 
);

CREATE TABLE graduates (
  id BIGSERIAL PRIMARY KEY,
  full_name VARCHAR(100) ,
  course VARCHAR(100) ,
  company VARCHAR(100) 
);

CREATE TABLE about (
  id BIGSERIAL PRIMARY KEY,
  title VARCHAR(200) ,
  content TEXT 
);

CREATE TABLE blog (
  id BIGSERIAL PRIMARY KEY ,
  title VARCHAR(200) ,
  content TEXT 
);

CREATE TABLE online_education (
  id BIGSERIAL PRIMARY KEY,
  title VARCHAR(200) ,
  description TEXT 
);

CREATE TABLE faq (
  id BIGSERIAL PRIMARY KEY,
  question TEXT ,
  answer TEXT 
);






-- kurslarning ichidagi ma'lumotlar
CREATE TABLE kiberxavfsizlik (id BIGSERIAL PRIMARY KEY, section VARCHAR(30), title VARCHAR(200), content TEXT);
CREATE TABLE full_stack (id BIGSERIAL PRIMARY KEY, section VARCHAR(30), title VARCHAR(200), content TEXT);
CREATE TABLE dasturlash_foundation (id BIGSERIAL PRIMARY KEY, section VARCHAR(30), title VARCHAR(200), content TEXT);
CREATE TABLE start_junior (id BIGSERIAL PRIMARY KEY, section VARCHAR(30), title VARCHAR(200), content TEXT);
CREATE TABLE sun_iy_intellekt_asoslari (id BIGSERIAL PRIMARY KEY, section VARCHAR(30), title VARCHAR(200), content TEXT);
CREATE TABLE machine_learning (id BIGSERIAL PRIMARY KEY, section VARCHAR(30), title VARCHAR(200), content TEXT);
CREATE TABLE data_analitika (id BIGSERIAL PRIMARY KEY, section VARCHAR(30), title VARCHAR(200), content TEXT);
CREATE TABLE smm_pro (id BIGSERIAL PRIMARY KEY, section VARCHAR(30), title VARCHAR(200), content TEXT);
CREATE TABLE videografiya (id BIGSERIAL PRIMARY KEY, section VARCHAR(30), title VARCHAR(200), content TEXT);
CREATE TABLE mobilografiya (id BIGSERIAL PRIMARY KEY, section VARCHAR(30), title VARCHAR(200), content TEXT);
CREATE TABLE ai_dizayn (id BIGSERIAL PRIMARY KEY, section VARCHAR(30), title VARCHAR(200), content TEXT);
CREATE TABLE ai_coding (id BIGSERIAL PRIMARY KEY, section VARCHAR(30), title VARCHAR(200), content TEXT);









INSERT INTO home_page (title, description) VALUES
('12 000+ muvaffaqiyatli bitiruvchi', 'Keyingisi siz bo`lishingiz mumkin!'),
('IT Learning Leader — 2024', '2024-yilda O`zbekistondagi eng yaxshi ta`lim muassasasi nominatsiyasi g`olibi.'),
('Ishga joylashtirish', 'TechJobs kompaniyasi orqali 2000+ o`quvchimiz ishga joylashgan.'),
('Kuchli mentorlar', 'Malakali mutaxassislardan kuchli bilimlar oling.'),
('24/7 kovorking', 'Ijobiy muhitdagi kovorking zonasi, wifi va netvorking imkoniyatlari.'),
('Chegirmalar', 'Qizlar uchun 10%, ingliz tili C1+ sertifikat egalariga 10% chegirma.'),
('StartUP inkubatsiyasi', 'G`oya egalari uchun inkubatsion loyiha orqali startapingizni rivojlantiring.'),
('Edfix platformasi', 'HR va kompyuter savodxonligi darslarini bepul o`rganing.'),
('Najot Ta`lim mobil ilovasi', 'Darslar jadvali va yutuqlaringizni doim nazorat qiling.');

-- COURSES
INSERT INTO courses (name, description, duration, price) VALUES
('Dasturlash Foundation', 'Dasturlash · Boshlang`ich · haftada 3 kun, 4 soat', '4 oy', 1800000),
('Start Junior', 'Dasturlash · 15-17 yosh · haftada 3 kun, 1,5 soat', '12 oy', 1200000),
('Sun`iy Intellekt Asoslari', 'Dizayn · haftada 2 kun, 2 soat · bittada to`lov', '2 oy', 3000000),
('Full-stack Dasturlash', 'Dasturlash · Intensiv · haftada 3 kun, 2 soat', '10 oy', 1600000),
('Kiberxavfsizlik', 'Dasturlash · Intensiv · haftada 3+3 kun, 3 soat', '8 oy', 2500000),
('Machine Learning', 'Dasturlash · Intensiv · haftada 6 kun, 2 soat', '8 oy', 2500000),
('Data Analitika', 'Dasturlash · Intensiv · haftada 3 kun, 2 soat', '7 oy', 2200000),
('SMM Pro', 'Marketing · Intensiv · haftada 3 kun, 2 soat', '4 oy', 2200000),
('Videografiya', 'Dizayn · haftada 3 kun, 2 soat', '6 oy', 2200000),
('Mobilografiya', 'Dizayn · haftada 3 kun, 2 soat', '2 oy', 2200000),
('AI Dizayn', 'Dizayn · haftada 3 kun, 2 soat', '4 oy', 2000000),
('AI Coding', 'Dasturlash · Boshlang`ich · haftada 2 marta, 2 soat', '4 oy', 1500000);

-- GRADUATES (saytda ism yo'q, faqat ish joylari bor)
INSERT INTO graduates (full_name, course, company) VALUES
(NULL, NULL, 'Uzum'), (NULL, NULL, 'Payme'), (NULL, NULL, 'Uzcard'),
(NULL, NULL, 'Asaxiy'), (NULL, NULL, 'Korzinka'), (NULL, NULL, 'MyTaxi'),
(NULL, NULL, 'Humo'), (NULL, NULL, 'Hamkorbank'), (NULL, NULL, 'Agrobank'),
(NULL, NULL, 'Asakabank'), (NULL, NULL, 'Davr Bank'), (NULL, NULL, 'Mediapark'),
(NULL, NULL, 'PDP'), (NULL, NULL, 'Udevs'), (NULL, NULL, 'Exadel'),
(NULL, NULL, 'iTechArt'), (NULL, NULL, 'Paynet'), (NULL, NULL, 'Mohir Dev');

-- ABOUT
INSERT INTO about (title, content) VALUES
('2018-yildan beri yoshlarni kelajak kasblariga tayyorlaymiz', 'O`zbekistondagi yetakchi AyTi ta`lim markazi. Bitiruvchilarni ish bilan ta`minlash uchun TechJobs kompaniyasiga asos solindi.'),
('2018', 'Najot Ta`lim tashkil topdi. Toshkentda zamonaviy AyTi ta`limga poydevor qo`yildi.'),
('2020', 'TechJobs ishga tushdi. Bitiruvchilarni ish bilan ta`minlash uchun alohida yo`nalish.'),
('2022', 'Filiallar kengaydi. Yangi filiallar va yo`nalishlar ochildi.'),
('2024', 'IT Learning Leader. Yilning eng yaxshi ta`lim muassasasi nominatsiyasi g`olibi.'),
('Manzil', 'Toshkent shahar, Chilonzor tumani, Qatortol ko`chasi, 1 uy. Tel: 78 888 9 888. Ish vaqti 09:00–18:00.'),
('Filiallar', 'Xadra, Chilonzor, Chimboy (Toshkent), Farg`ona, Samarqand, Xorazm.');

--  BLOG
INSERT INTO blog (title, content) VALUES
('Jamoaviy Junior Battle musobaqasi', 'Start Junior yo`nalishi talabalarining bilimlarini sinash maqsadida musobaqa tashkil etildi.'),
('Autumn vibe xayriya tadbiri', 'Shirinliklar savdosi orqali nogironligi bor bolalarga xayriya mablag`lari yig`ildi.'),
('Kiberxavfsizlik nega muhim?', 'Shaxsiy ma`lumotlarni himoya qilish, firibgarlikdan saqlanish va kiberhujumlarning oldini olish asoslari.'),
('Universitetda o`qib turib, IT o`rganish mumkinmi?', 'Vaqtni taqsimlash, yo`nalish tanlash, portfolio yaratish va birinchi ish topish bo`yicha qo`llanma.'),
('Onlayn yoki oflayn kurs: sizga qaysi biri mos?', 'Onlayn va oflayn ta`limning farqlari, afzalliklari va kamchiliklari.'),
('Bitiruv marosimi', 'Najot Ta`limda 90 dan ortiq bitiruvchilarga sertifikatlar topshirildi.');

-- ONLINE EDUCATION
INSERT INTO online_education (title, description) VALUES
('Edfix platformasi', 'Edfix platformasidan HR va kompyuter savodxonligi darslarini bepul o`rganing. Sayt: https://edfix.uz');

-- FAQ
INSERT INTO faq (question, answer) VALUES
('Najot Ta`limda qanday kurslar bor?', 'Dasturlash, Dizayn va Marketing yo`nalishida intensiv va odatiy kurslar mavjud.'),
('Til kurslari bormi?', 'Til kurslari mavjud emas. Dasturlash, grafik dizayn va marketing yo`nalishlari bo`yicha ta`lim beriladi.'),
('Najot Ta`lim ish bilan ta`minlaydimi?', 'Kursni muvaffaqiyatli bitirgan o`quvchilarga ma`lum shartlar asosida ish taklifi beriladi.'),
('Yosh chegarasi qanday?', '16 yoshdan 35 yoshgacha. 14-16 yosh yoki 35 dan yuqori o`quvchilar suhbat asosida o`qishi mumkin.'),
('Kimlarga grant ajratiladi?', 'Yoshlar ishlari agentligining Kelajak kasblari granti asosida 6 oygacha 1 mln 300 minggacha to`lov qoplanadi.'),
('Najot Ta`lim qayerda joylashgan?', 'Toshkentda (Xadra, Chilonzor, Chimboy), Farg`ona, Samarqand va Xorazmda. Call-markaz: 78 888 9 888.');


SELECT * FROM home_page;
SELECT * FROM courses;
SELECT * FROM graduates ;
SELECT * FROM about;
SELECT * FROM blog;
SELECT * FROM online_education;
SELECT * FROM faq;







-- KURSLARNING ICHKI MA`LUMOTLARI
INSERT INTO kiberxavfsizlik (section, title, content) VALUES
('info', 'Kiberxavfsizlik', 'Pentesting, Linux, tarmoq xavfsizligi va etik xakerlik — amaliyot asosida.'),
('category', 'Yo`nalish', 'Dasturlash · Intensiv'),
('schedule', 'Davomiyligi', '8 oy · haftada 3+3 kun · 3 soat'),
('for_whom', 'AyTi va texnologiyaga qiziqadiganlar', NULL),
('for_whom', 'Yoshligidan hakerlar faoliyatiga qiziqqanlar', NULL),
('for_whom', 'IT yo`nalishida tahsil olayotgan talabalar', NULL),
('for_whom', 'Junior dasturchilar', NULL),
('for_whom', 'IT o`qituvchilari', NULL),
('for_whom', 'Kasbini o`zgartirmoqchi bo`lganlar', NULL),
('module', '1-modul. Asoslar va qonunchilik', 'CIA triadasi, Etik xakerlik, Kali Linux, VirtualBox'),
('module', '2-modul. Linux OS', 'Bash scriptlar, SSH, UFW, Wireshark bilan tarmoq tahlili'),
('module', '3-modul. Windows OS', 'Active Directory, Mimikatz, Privilege escalation'),
('module', '4-modul. Tarmoq asoslari va hujumlar', 'OSI, TCP/IP, Nmap, MITM, DNS spoofing'),
('module', '5-modul. Pentesting vositalari', 'Metasploit, Burp Suite, DVWA, TryHackMe'),
('module', '6-modul. Web Pentesting (OWASP Top 10)', 'XSS, SQLi, CSRF, SSRF va boshqalar'),
('module', '7-modul. Ekspluatatsiya', 'Buffer overflow, Reverse shell, Credential harvesting'),
('module', '8-modul. Yakuniy loyiha va sertifikat', 'Real infratuzilmaga pentest, Hisobot tayyorlash'),
('skill', 'Junior Cybersecurity Engineer', NULL),
('skill', 'Threat Intelligence Analyst', NULL),
('skill', 'Cybersecurity GRC Assistant', NULL),
('skill', 'Freelance Pentester / Bug Bounty', NULL),
('salary', 'Eng past maosh', '$400'),
('salary', 'O`rtacha maosh', '$800'),
('salary', 'Eng yuqori maosh', '$2000+'),
('laptop', 'Protsessor', 'Intel Core i5 (12-avlod)'),
('laptop', 'RAM', '8 GB'),
('laptop', 'Asosiy xotira', 'SSD 256 GB yoki HDD 512 GB'),
('laptop', 'Operatsion tizim', 'Windows 10/11 yoki Linux (64-bit, virtuallashtirish yoqilgan)'),
('price', 'Toshkent — oyiga', '2 500 000 so`m'),
('price', 'Toshkent — ikkiga bo`lib', '9 500 000 so`m'),
('price', 'Toshkent — bittada', '18 000 000 so`m'),
('price', 'Viloyat — oyiga', '1 900 000 so`m'),
('price', 'Viloyat — ikkiga bo`lib', '7 220 000 so`m'),
('price', 'Viloyat — bittada', '13 680 000 so`m'),
('faq', 'Bu kursni o`rganish uchun dasturlashni mukammal bilish shartmi?', 'Yo`q, boshlang`ich C va Python bilimlari yetarli. Asosiy urg`u tizimlar bilan ishlash va xavfsizlikni tushunishda.'),
('faq', 'Kurs faqat offline formatdami?', 'Ha, kurs 100% offline, Toshkent shahrida. Chunki laboratoriyalar va jamoaviy amaliyot muhim.');

INSERT INTO full_stack (section, title, content) VALUES
('info', 'Full-stack Dasturlash', 'Qisqa muddatda kasb o`rganib, daromadga chiqing! Frontend + Backend + AI.'),
('category', 'Yo`nalish', 'Dasturlash · Intensiv'),
('schedule', 'Davomiyligi', '10 oy · haftada 3 kun · 2 soat'),
('for_whom', 'Zamonaviy va talab yuqori bo`lgan kasb egasi bo`lishni istaganlar', NULL),
('for_whom', 'O`z kasbini o`zgartirishni istaganlar', NULL),
('for_whom', 'Startup yaratishni istaganlar', NULL),
('module', '1-bo`lim. Dasturlash asoslari', 'HTML, CSS, JavaScript (ES6+), OOP, Async, Git'),
('module', '2-bo`lim. JavaScript Pro + TypeScript', 'React komponentlar, State, Props, Hooks'),
('module', '3-bo`lim. Frontend — React', 'State management, Router, API integratsiya, Node.js, Express'),
('module', '4-bo`lim. Backend, xavfsizlik va AI', 'REST API, Maʼlumotlar bazasi, Autentifikatsiya, OpenAI integratsiya'),
('module', '5-bo`lim. Professional ko`nikmalar', 'Kod sifati, Portfolio, Texnik intervyularga tayyorgarlik'),
('module', '6-bo`lim. Yakuniy loyiha', 'To`liq Full-Stack ilova, Real domenga joylashtirish'),
('skill', 'Zamonaviy veb-saytlar yaratish (HTML, CSS, JS)', NULL),
('skill', 'React bilan interaktiv interfeyslar', NULL),
('skill', 'Node.js va maʼlumotlar bazasi bilan backend', NULL),
('skill', 'Tashqi servislar va API integratsiyasi', NULL),
('skill', 'Kiberxavfsizlik asoslari va AI vositalari', NULL),
('skill', 'To`liq Full-Stack loyihalarni deploy qilish', NULL),
('skill', 'Professional portfolio va freelance', NULL),
('salary', 'Eng past maosh', '$300'),
('salary', 'O`rtacha maosh', '$800'),
('salary', 'Eng yuqori maosh', '$2000+'),
('laptop', 'Protsessor', 'Intel Core i5 (12-avlod)'),
('laptop', 'RAM', '8 GB'),
('laptop', 'Asosiy xotira', 'SSD 256 GB yoki HDD 512 GB'),
('price', 'Toshkent — oyiga', '1 600 000 so`m'),
('price', 'Toshkent — ikkiga bo`lib', '7 600 000 so`m'),
('price', 'Toshkent — bittada', '14 400 000 so`m'),
('price', 'Viloyat — oyiga', '1 000 000 so`m'),
('price', 'Viloyat — ikkiga bo`lib', '4 750 000 so`m'),
('price', 'Viloyat — bittada', '9 000 000 so`m');

INSERT INTO dasturlash_foundation (section, title, content) VALUES
('info', 'Dasturlash Foundation', 'Dasturlash sohasiga mustahkam poydevor: C, Python, algoritmlar va mantiqiy fikrlash.'),
('category', 'Yo`nalish', 'Dasturlash · Boshlang`ich'),
('schedule', 'Davomiyligi', '4 oy · haftada 3 kun · 4 soat'),
('for_whom', 'Dasturlash sohasiga endi kirib kelayotganlar', NULL),
('for_whom', 'Qaysi AyTi yo`nalishini tanlashni bilmaganlar', NULL),
('for_whom', 'Kuchli fundamental bilim olishni istaganlar', NULL),
('module', 'Kompyuter savodxonligi', 'Operatsion tizimlar bilan ishlash, Raqamli vositalardan foydalanish'),
('module', 'C va Python', 'Dasturlashning asosiy tushunchalari, Amaliy dasturlar yaratish'),
('module', 'Dasturlash mantig`i va strukturasi', 'Kodlarning tuzilishi, Ishlash tamoyillari'),
('module', 'Algoritmlar va mantiqiy fikrlash', 'Muammolarni tahlil qilish, Yechim topish'),
('module', 'Kelgusi yo`nalishlar uchun poydevor', 'Backend, Frontend va AI yo`nalishlari uchun tayyorgarlik'),
('skill', 'Tanlangan yo`nalishdagi dasturlash tilida va uning freymvorklari bilan ishlash', NULL),
('skill', 'MVC arxitekturasi asosida dasturlar yaratish', NULL),
('skill', 'Design Patterns tamoyillarini kod yozishda qo`llash', NULL),
('skill', 'API va RESTful servislar bilan ishlash', NULL),
('skill', 'Texnik topshiriq asosida mustaqil loyihalar ishlab chiqish', NULL),
('laptop', 'Protsessor', 'Intel Core i3 (12-avlod)'),
('laptop', 'RAM', '4 GB'),
('laptop', 'Asosiy xotira', 'SSD 128 GB yoki HDD 512 GB'),
('price', 'Toshkent — oyiga', '1 800 000 so`m'),
('price', 'Toshkent — ikkiga bo`lib', '3 420 000 so`m'),
('price', 'Toshkent — bittada', '6 480 000 so`m'),
('price', 'Viloyat — oyiga', '1 400 000 so`m'),
('price', 'Viloyat — ikkiga bo`lib', '2 660 000 so`m'),
('price', 'Viloyat — bittada', '5 040 000 so`m');


INSERT INTO start_junior (section, title, content) VALUES
('info', 'Start Junior', 'Start Junior: 15–17 yoshlilar uchun AyTi kurs.'),
('category', 'Yoʻnalish', 'Dasturlash · 15–17 yosh'),
('schedule', 'Davomiyligi', '12 oy · haftada 3 kun · 1,5 soat'),
('for_whom', 'Farzandini kelajakda mutaxassis sifatida koʻrmoqchi ota-onalar', NULL),
('for_whom', 'AyTi va dasturlashga qiziqadigan yoshlar', NULL),
('for_whom', 'Kompyuterdan foydali maqsadda foydalanishni istovchilar', NULL),
('for_whom', 'Mantiqiy va kreativ fikrlashni rivojlantirmoqchi boʻlganlar', NULL),
('for_whom', 'Kelajak kasbiga poydevor qoʻymoqchi boʻlganlar', NULL),
('for_whom', 'Vaqtini foydali oʻtkazishini istovchilar', NULL),
('module', 'Kompyuter savodxonligi', 'Google Docs, Sheets, Canva, Ofis dasturlari'),
('module', 'Mantiqiy va algoritmik fikrlash', 'Mantiqiy fikrlashni rivojlantirish, Algoritmik yondashuv'),
('module', 'HTML/CSS', 'Portfolio yaratish, Shaxsiy web-sayt yaratish'),
('module', 'JavaScript', 'Calculator va To-do app kabi mini loyihalar'),
('module', 'Python', 'Telegram bot yaratish'),
('module', 'Jamoada ishlash', 'Loyihalarni taqdim qilish tajribasi'),
('price', 'Toshkent — oyiga', '1 200 000 soʻm'),
('price', 'Toshkent — ikkiga boʻlib', '6 840 000 soʻm'),
('price', 'Toshkent — bittada', '12 960 000 soʻm'),
('price', 'Viloyat — oyiga', '800 000 soʻm'),
('price', 'Viloyat — ikkiga boʻlib', '4 560 000 soʻm'),
('price', 'Viloyat — bittada', '8 640 000 soʻm'),
('faq', 'Farzandim kompyuter va dasturlashni bilmasa ham qatnasha oladimi?', 'Ha. Kurs boshlangʻich darajadagilar uchun tuzilgan, kompyuter savodxonligi va dasturlash asoslari noldan oʻrgatiladi.'),
('faq', 'Kurs yakunida farzandim qanday natijalarga erisha oladi?', 'Kompyuter savodxonligi, algoritmik fikrlash, muammo yechish va dasturlash asoslarini egallab, keyingi AyTi yoʻnalishlarini oʻrganish uchun mustahkam poydevorga ega boʻladi.');



INSERT INTO sun_iy_intellekt_asoslari (section, title, content) VALUES
('info', 'Sunʼiy Intellekt Asoslari', '16 ta darsda AI vositalarini oʻzlashtirib, samaradorlikni oshiring.'),
('category', 'Yoʻnalish', 'Dizayn'),
('schedule', 'Davomiyligi', '2 oy · haftada 2 kun · 2 soat'),
('for_whom', 'Oʻz kasbi bor, samaradorlikni oshirmoqchi boʻlganlar', NULL),
('for_whom', 'KPI, hisobot va taqdimotlar ishining asosiy qismi boʻlganlar', NULL),
('for_whom', 'Kundalik hayotda samaradorlikni oshirmoqchi boʻlganlar', NULL),
('for_whom', 'Kontent va vizual materiallar yaratmoqchi boʻlganlar', NULL),
('for_whom', 'Tadbirkorlar, SMM va marketing sohasi vakillari', NULL),
('module', 'SI asoslari', 'Machine Learning, Deep Learning, Neyron tarmoqlar'),
('module', 'Generativ SI', 'ChatGPT, Midjourney, DALL·E, Jasper'),
('module', 'Prompt Injinering', 'SIʼdan aniq natija olish uchun promptlar'),
('module', 'No-code avtomatlashtirish', 'Zapier, Make, Notion AI'),
('module', 'Kontent, vizual, audio va tahlil', 'Kontent tahlili, Vizual tahlil, Audio tahlil'),
('module', 'Real loyiha', 'Oʻz kasbingizga mos avtomatlashtirish'),
('laptop', 'Protsessor', 'Intel Core i3 (12-avlod)'),
('laptop', 'RAM', '8 GB'),
('laptop', 'Asosiy xotira', 'SSD 256 GB'),
('price', 'Toshkent — bittada', '3 000 000 soʻm'),
('price', 'Viloyat — bittada', '2 500 000 soʻm');

INSERT INTO ai_coding (section, title, content) VALUES
('info', 'AI Coding', 'Gʻoyadan tortib ishlayotgan saytu-ilovagacha. Kod yozishni bilmasangiz ham AI bilan dasturlarni oʻzingiz yarating.'),
('category', 'Yoʻnalish', 'Dasturlash · Boshlangʻich'),
('schedule', 'Davomiyligi', '4 oy · haftada 2 marta · 2 soat'),
('for_whom', 'Oʻz gʻoyasini mahsulotga aylantirmoqchi boʻlganlar', NULL),
('for_whom', 'Zamonaviy va yuqori talabgir kasb egallamoqchi boʻlganlar', NULL),
('for_whom', 'Oʻz kasbini oʻzgartirishni istaganlar', NULL),
('for_whom', 'Frilanser sifatida qoʻshimcha daromad qidirayotganlar', NULL),
('for_whom', 'Portfolio va real loyihalar orqali ish topishni istaganlar', NULL),
('for_whom', 'Dasturlashni bilib, ishini AI bilan tezlashtirmoqchi boʻlganlar', NULL),
('module', '1-boʻlim. Kompyuter, AI va vibe coding asoslari', 'Vibe coding nima, Kompyuter asoslari, Sayt/bot/ilova farqi, LLM qanday ishlaydi, Prompt Engineering, Birinchi veb-sahifa, Shaxsiy sahifani jonli chiqarish'),
('module', '2-boʻlim. Vibe coding asoslari va Telegram bot', 'Terminal, Git va GitHub, Cursor bilan tanishuv, Claude Code va Antigravity, Telegram bot yaratish, Botni serverga yuklash (24/7), Oraliq imtihon'),
('module', '3-boʻlim. Startup, UI/UX, server va saytlar', 'Startup asoslari, Narx strategiyasi, UX va wireframe, UI va Figma, Server/database/deploy, Landing page, Modul loyihasi'),
('module', '4-boʻlim. Murakkab AI mahsulotlar', 'CRM tizimi, Koʻp rolli dashboard, AI funksiyalar, AI agentlar, SaaS mahsulot, MVP va pitch, Hackathon Day, Yakuniy imtihon va Demo Day'),
('skill', 'Kompyuterni ishonchli boshqarish va birinchi jonli veb-sahifani chiqarish', NULL),
('skill', 'Uchta AI asbobini solishtirib, serverda 24/7 ishlaydigan birinchi mahsulotni ishga tushirish', NULL),
('skill', 'Oʻz gʻoyangizni topish, bozor nuqtai nazaridan baholash, dizayn qilish va sotiladigan sayt qurish', NULL),
('skill', 'Database, koʻp rolli va AI integratsiyali toʻliq mahsulot qurish va himoya qilish', NULL),
('skill', 'Prompt Engineering orqali AI modellar bilan aniq natijaga yoʻnaltirilgan ishlash', NULL),
('skill', 'Gʻoyadan MVP darajasidagi tayyor mahsulotgacha yoʻlni mustaqil bosib oʻtish', NULL),
('laptop', 'Protsessor', 'Intel Core i3 (12-avlod)'),
('laptop', 'RAM', '4 GB'),
('laptop', 'Asosiy xotira', 'SSD 128 GB yoki HDD 512 GB'),
('price', 'Toshkent — oyiga', '1 500 000 soʻm'),
('price', 'Toshkent — ikkiga boʻlib', '2 850 000 soʻm'),
('price', 'Toshkent — bittada', '5 400 000 soʻm'),
('price', 'Xorazm va Samarqand — oyiga', '1 000 000 soʻm'),
('price', 'Xorazm va Samarqand — ikkiga boʻlib', '1 900 000 soʻm'),
('price', 'Xorazm va Samarqand — bittada', '3 600 000 soʻm'),
('price', 'Fargʻona — oyiga', '1 200 000 soʻm'),
('price', 'Fargʻona — ikkiga boʻlib', '2 280 000 soʻm'),
('price', 'Fargʻona — bittada', '4 320 000 soʻm');


INSERT INTO ai_dizayn (section, title, content) VALUES
('info', 'AI Dizayn', 'Sunʼiy intellekt yordamida professional dizaynlar yarating.'),
('category', 'Yoʻnalish', 'Dizayn'),
('schedule', 'Davomiyligi', '4 oy · haftada 3 kun · 2 soat'),
('for_whom', 'Zamonaviy kasb oʻrganishni istaganlar', NULL),
('for_whom', 'Dizayn koʻnikmalarini yuqori darajaga olib chiqmoqchilar', NULL),
('for_whom', 'Ijtimoiy tarmoqlar uchun kontent yaratishni istaganlar', NULL),
('for_whom', 'Qoʻshimcha daromad topishni istaganlar', NULL),
('for_whom', 'Dizayn sohasiga qiziquvchilar', NULL),
('module', 'AI Dizayn asoslari', 'Ranglar, Shriftlar, Kompozitsiya, Kreativ fikrlash'),
('module', 'AI vositalari bilan dizayn', 'ChatGPT, Midjourney, Adobe Firefly, Canva AI'),
('module', 'Ijtimoiy tarmoqlar uchun dizayn', 'Postlar, Storylar, Bannerlar'),
('module', 'Brending va vizual identitet', 'Logo, Moodboard, Korporativ uslub'),
('module', 'Portfolio va mijozlar bilan ishlash', 'Portfolio tayyorlash, Mijozlar bilan ishlash'),
('salary', 'Eng past maosh', '$350'),
('salary', 'Oʻrtacha maosh', '$700'),
('salary', 'Eng yuqori maosh', '$1200+'),
('laptop', 'Protsessor', 'Intel Core i5 (12-avlod)'),
('laptop', 'RAM', '8 GB'),
('laptop', 'Asosiy xotira', 'SSD 256 GB'),
('price', 'Toshkent — oyiga', '2 000 000 soʻm'),
('price', 'Toshkent — ikkiga boʻlib', '3 800 000 soʻm'),
('price', 'Toshkent — bittada', '7 200 000 soʻm'),
('price', 'Viloyat — oyiga', '1 500 000 soʻm'),
('price', 'Viloyat — ikkiga boʻlib', '2 850 000 soʻm'),
('price', 'Viloyat — bittada', '5 400 000 soʻm');

INSERT INTO mobilografiya (section, title, content) VALUES
('info', 'Mobilografiya', 'Telefon orqali professional kontent — 2 oyda kasb egallang.'),
('category', 'Yoʻnalish', 'Dizayn'),
('schedule', 'Davomiyligi', '2 oy · haftada 3 kun · 2 soat'),
('for_whom', 'Zamonaviy kasb oʻrganishni istaganlar', NULL),
('for_whom', 'Ijtimoiy tarmoqlar uchun kontent yaratishni istaganlar', NULL),
('for_whom', 'Biznesi uchun kontent yaratmoqchi boʻlganlar', NULL),
('for_whom', 'Qoʻshimcha daromad topishni istaganlar', NULL),
('for_whom', 'Telefonda video olishga qiziquvchilar', NULL),
('module', 'Mobil videografiya asoslari', 'Telefon kamerasi, Kadr, Yorugʻlik'),
('module', 'CapCut va VN montaj', 'CapCut, VN montaj'),
('module', 'Motion Ninja — 3D kamera treking va effektlar', '3D kamera treking, Effektlar'),
('module', 'Motion grafika va keyframe', 'Motion grafika, Keyframe'),
('module', 'Canvada vizual dizayn', 'Canvada vizual dizayn'),
('module', 'Hypic bilan vizualni yaxshilash', 'Hypic bilan vizualni yaxshilash'),
('salary', 'Eng past maosh', '$250'),
('salary', 'Oʻrtacha maosh', '$500'),
('salary', 'Eng yuqori maosh', '$900+'),
('price', 'Toshkent — oyiga', '2 200 000 soʻm'),
('price', 'Toshkent — bittada', '3 960 000 soʻm'),
('price', 'Viloyat — oyiga', '1 200 000 soʻm'),
('price', 'Viloyat — bittada', '2 160 000 soʻm');

INSERT INTO videografiya (section, title, content) VALUES
('info', 'Videografiya', 'Qisqa muddatda kasb oʻrganib, daromadga chiqing!'),
('category', 'Yoʻnalish', 'Dizayn'),
('schedule', 'Davomiyligi', '6 oy · haftada 3 kun · 2 soat'),
('for_whom', 'Zamonaviy kasb egasi boʻlishni istaganlar', NULL),
('for_whom', 'Mobilografiyadan professional videografiyaga oʻtishni istaganlar', NULL),
('for_whom', 'Oʻz kasbini oʻzgartirishni istaganlar', NULL),
('for_whom', 'Oʻz bilimini yanada mustahkamlamoqchi boʻlganlar', NULL),
('for_whom', 'Qoʻshimcha kasb orqali daromad manbai izlayotganlar', NULL),
('for_whom', 'Biznes uchun kuchli kontent yaratishni istaganlar', NULL),
('module', '1-boʻlim. Premiere Pro va montaj asoslari', 'Premiere Pro, Montaj asoslari'),
('module', '2-boʻlim. Montaj psixologiyasi va storytelling', 'Montaj psixologiyasi, Storytelling'),
('module', '3-boʻlim. Professional syomka va kamera', 'Professional syomka, Kamera bilan ishlash'),
('module', '4-boʻlim. Mustaqil amaliy tajriba', 'Mustaqil amaliy tajriba'),
('module', '5-boʻlim. After Effects — professional effektlar', 'After Effects, Professional effektlar'),
('module', '6-boʻlim. Mijoz topish va ular bilan ishlash', 'Mijoz topish, Mijozlar bilan ishlash'),
('salary', 'Eng past maosh', '$400'),
('salary', 'Oʻrtacha maosh', '$700'),
('salary', 'Eng yuqori maosh', '$1500'),
('laptop', 'Protsessor', 'Intel Core i5 (12-avlod)'),
('laptop', 'RAM', '8 GB'),
('laptop', 'Asosiy xotira', 'SSD 256 GB yoki HDD 512 GB'),
('price', 'Toshkent — oyiga', '2 200 000 soʻm'),
('price', 'Toshkent — ikkiga boʻlib', '6 270 000 soʻm'),
('price', 'Toshkent — bittada', '11 880 000 soʻm'),
('price', 'Viloyat — oyiga', '1 500 000 soʻm'),
('price', 'Viloyat — ikkiga boʻlib', '4 275 000 soʻm'),
('price', 'Viloyat — bittada', '8 100 000 soʻm');

INSERT INTO data_analitika (section, title, content) VALUES
('info', 'Data Analitika', 'SQL, Excel, Python va Power BI bilan maʼlumotlardan qaror chiqarishni oʻrganing.'),
('category', 'Yoʻnalish', 'Dasturlash · Intensiv'),
('schedule', 'Davomiyligi', '7 oy · haftada 3 kun · 2 soat'),
('for_whom', 'Buxgalteriya, moliya sohasidagilar', NULL),
('for_whom', 'Sonlar, grafiklar va statistika bilan ishlashni yoqtiradiganlar', NULL),
('for_whom', 'Talab va maoshi yuqori barqaror kasb egallamoqchi boʻlganlar', NULL),
('for_whom', 'Muammoni chuqur tahlil qilishga qiziquvchilar', NULL),
('for_whom', 'Mantiq va faktlarga tayanib qaror qabul qiluvchilar', NULL),
('for_whom', 'Biznes qarorlarini raqamlar asosida qabul qilmoqchi boʻlganlar', NULL),
('for_whom', 'Marketing va sotuvda natijani data bilan oshirmoqchi boʻlganlar', NULL),
('module', 'SQL', 'Maʼlumotlar bazasidan olish, Filtrlash, Tartiblash, Tahlil qilish'),
('module', 'Excel', 'Maʼlumotlarni tahlil qilish, Tushunarli hisobotlarga aylantirish'),
('module', 'Python', 'Pandas, Matplotlib, Seaborn bilan tozalash, tahlil, vizualizatsiya'),
('module', 'Power BI', 'Interaktiv dashboard, Biznes hisobotlar'),
('module', 'Statistik tahlil', 'A/B testlar, Regressiya, Gipoteza tekshirish'),
('salary', 'Eng past maosh', '$400'),
('salary', 'Oʻrtacha maosh', '$700'),
('salary', 'Eng yuqori maosh', '$2000+'),
('laptop', 'Protsessor', 'Intel Core i5 (12-avlod)'),
('laptop', 'RAM', '8 GB'),
('laptop', 'Asosiy xotira', 'SSD 256 GB yoki HDD 512 GB'),
('price', 'Toshkent — oyiga', '2 200 000 soʻm'),
('price', 'Toshkent — ikkiga boʻlib', '7 315 000 soʻm'),
('price', 'Toshkent — bittada', '13 860 000 soʻm'),
('price', 'Viloyat — oyiga', '1 500 000 soʻm'),
('price', 'Viloyat — ikkiga boʻlib', '4 987 500 soʻm'),
('price', 'Viloyat — bittada', '9 450 000 soʻm');



INSERT INTO machine_learning (section, title, content) VALUES
('info', 'Machine Learning', 'Sunʼiy intellekt, neyron tarmoqlar va deep learning — noldan deploymentgacha.'),
('category', 'Yoʻnalish', 'Dasturlash · Intensiv'),
('schedule', 'Davomiyligi', '8 oy · haftada 6 kun · 2 soat'),
('for_whom', 'Sunʼiy intellektga qiziquvchilar', NULL),
('for_whom', 'Dasturchilar', NULL),
('module', '1-modul. Ehtimollar, statistika va Python', 'NumPy, Pandas, Matplotlib, Seaborn'),
('module', '2-modul. Matematika: algebra va calculus', 'Vektorlar, Matritsalar, Gradient, Optimallashtirish'),
('module', '3-modul. Klassik ML algoritmlari', 'Linear/Logistic Regression, SVM, KNN, Decision Tree'),
('module', '4-modul. Ensemble modellar', 'EDA, Feature engineering, XGBoost, CatBoost'),
('module', '5-modul. Deep Learning: CNN va RNN', 'Neyron tarmoqlar, LSTM, Hyperparameter tuning'),
('module', '6-modul. Transformer modellar', 'Stacking, Blending, Pipelines, Interpretability'),
('module', '7-modul. Reinforcement Learning', 'Transfer learning, RLHF asoslari'),
('module', '8-modul. Yakuniy loyiha va deployment', 'End-to-end loyiha, API, Docker, Cloud'),
('salary', 'Eng past maosh', '$500'),
('salary', 'Oʻrtacha maosh', '$900'),
('salary', 'Eng yuqori maosh', '$2500'),
('laptop', 'Protsessor', 'Intel Core i5 (12-avlod)'),
('laptop', 'RAM', '8 GB'),
('laptop', 'Asosiy xotira', 'SSD 256 GB yoki HDD 512 GB'),
('price', 'Toshkent — oyiga', '2 500 000 soʻm'),
('price', 'Toshkent — ikkiga boʻlib', '9 500 000 soʻm'),
('price', 'Toshkent — bittada', '18 000 000 soʻm');



SELECT * FROM kiberxavfsizlik;
SELECT * FROM full_stack;
SELECT * FROM dasturlash_foundation;
SELECT * FROM start_junior;
SELECT * FROM sun_iy_intellekt_asoslari;
SELECT * FROM machine_learning;
SELECT * FROM data_analitika;
SELECT * FROM smm_pro;
SELECT * FROM videografiya;
SELECT * FROM mobilografiya;
SELECT * FROM ai_dizayn;
SELECT * FROM ai_coding;



CREATE TABLE users(
  id BIGSERIAL PRIMARY KEY,
  name VARCHAR(200) NOT NULL,
  email VARCHAR(145) NOT NULL,
  password VARCHAR(299) NOT NULL
);
INSERT INTO users(name, email, password)VALUES(
  'Aziz', 'Malikov005@gmail.com', 'lazizz0022'
);
# 🎓 LearnFlow — Online Learning Platform

A full-stack Java project built with **Spring Boot + Spring MVC + Thymeleaf**.

---

## 📁 Project Structure

```
learnflow/
├── src/
│   ├── main/
│   │   ├── java/com/learnflow/
│   │   │   ├── LearnFlowApplication.java       # Entry point
│   │   │   ├── config/
│   │   │   │   └── DataSeeder.java             # Seeds 12 courses on startup
│   │   │   ├── controller/
│   │   │   │   ├── HomeController.java         # MVC page controllers
│   │   │   │   └── ApiController.java          # REST JSON endpoints
│   │   │   ├── model/
│   │   │   │   ├── Course.java
│   │   │   │   ├── Lesson.java
│   │   │   │   └── Enrollment.java
│   │   │   ├── repository/
│   │   │   │   ├── CourseRepository.java
│   │   │   │   ├── LessonRepository.java
│   │   │   │   └── EnrollmentRepository.java
│   │   │   └── service/
│   │   │       └── CourseService.java
│   │   └── resources/
│   │       ├── templates/                      # Thymeleaf HTML pages
│   │       │   ├── index.html                  # Home page
│   │       │   ├── courses.html                # Course listing
│   │       │   ├── course-detail.html          # Course detail + lessons
│   │       │   └── my-courses.html             # Dashboard
│   │       ├── static/
│   │       │   ├── css/style.css
│   │       │   └── js/main.js
│   │       └── application.properties
└── pom.xml
```

---

## 🚀 How to Run

### Prerequisites
- Java 17+
- **No Maven install required** if you use the included **Maven Wrapper** (`mvnw` / `mvnw.cmd`).

### Steps (Maven Wrapper — recommended)

```bash
cd learnflow
chmod +x mvnw   # macOS / Linux only
./mvnw spring-boot:run
```

Windows (PowerShell):

```powershell
cd learnflow
.\mvnw.cmd spring-boot:run
```

### Steps (system Maven, optional)

```bash
cd learnflow
mvn spring-boot:run
```

Open **http://localhost:8080** in your browser.

---

## ☁️ Deploy on Railway (GitHub + Docker)

The repo root includes a `Dockerfile` that builds with **`./mvnw`** inside Linux, so Railway does **not** need Maven on your laptop.

1. Push the repo to GitHub (include `learnflow/mvnw`, `learnflow/mvnw.cmd`, and `learnflow/.mvn/`).
2. Railway → **New Project** → **Deploy from GitHub** → select the repo.
3. Create a public **HTTP** service from the same deployment; Railway injects **`PORT`** (the app uses `server.port=${PORT:8080}`).

**Optional MySQL** (persistent data; same Railway project):

- Add Railway’s **MySQL** plugin.
- On the **web** service, add variables referencing the MySQL service, for example:
  - `SPRING_DATASOURCE_URL` = `jdbc:mysql://${{MySQL.MYSQLHOST}}:${{MySQL.MYSQLPORT}}/${{MySQL.MYSQLDATABASE}}?allowPublicKeyRetrieval=true&useSSL=false&serverTimezone=UTC`
  - `SPRING_DATASOURCE_USERNAME` = `${{MySQL.MYSQLUSER}}`
  - `SPRING_DATASOURCE_PASSWORD` = `${{MySQL.MYSQLPASSWORD}}`
  - `SPRING_JPA_HIBERNATE_DDL_AUTO` = `update`

Without MySQL, the app still runs using **in-memory H2** (OK for demos; data is lost when the instance restarts).

See the root [README.md](../README.md) for the same steps in plain language.

### H2 Console (inspect the database)
Visit: **http://localhost:8080/h2-console**
- JDBC URL: `jdbc:h2:mem:learnflowdb`
- Username: `sa` | Password: *(empty)*

---

## 🗄️ Switch to MySQL (optional)

1. Create a database:
```sql
CREATE DATABASE learnflowdb;
```

2. In `application.properties`, comment out H2 lines and uncomment MySQL lines:
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/learnflowdb?createDatabaseIfNotExist=true&useSSL=false&serverTimezone=UTC
spring.datasource.username=root
spring.datasource.password=yourpassword
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect
```

---

## 🔌 REST API Endpoints

| Method | URL | Description |
|--------|-----|-------------|
| GET | `/api/courses` | List all courses (`?q=search&level=beginner`) |
| GET | `/api/courses/{id}` | Get single course |
| POST | `/api/courses/{id}/enroll` | Enroll in a course |
| GET | `/api/my-courses` | My enrolled courses |
| POST | `/api/courses/{cid}/lessons/{lid}/toggle` | Mark lesson complete/incomplete |

---

## 📋 Features Implemented

### Phase 1–2 ✅
- Homepage with featured courses and live stats
- Course listing page with search & level filter

### Phase 3 ✅
- Enrollment system (one-click enroll)
- My Courses dashboard

### Phase 4 ✅
- Lesson completion toggling
- Progress bar (percentage tracking)
- Certificate badge on 100% completion

### Phase 5 ✅
- Search (by title, tags, description)
- Filter by level (Beginner / Intermediate / Advanced)
- H2 persistence (swap to MySQL for production)

---

## 🔮 Next Steps (Advanced/Optional)

- **Authentication** — Add Spring Security with mock login/signup
- **Admin Panel** — Add/edit/delete courses via `/admin`
- **Certificate PDF** — Generate downloadable PDF on completion
- **Video Player** — Embed YouTube/HTML5 video per lesson
- **JDBC template** — Add a raw JDBC example alongside JPA

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|------------|
| Frontend | Thymeleaf, HTML5, CSS3, JavaScript |
| Backend | Java 17, Spring Boot 3.2, Spring MVC |
| ORM | Spring Data JPA + Hibernate |
| Database | H2 (dev) / MySQL (prod) |
| Build | Maven |

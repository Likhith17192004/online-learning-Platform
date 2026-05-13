# LearnFlow

Spring Boot web app (Thymeleaf UI + REST APIs + JPA). One deployable JAR — not a separate Node/React repo, so you do not use `npm run build` here.

## Run locally (no Maven on PATH)

```powershell
cd learnflow
.\mvnw.cmd spring-boot:run
```

On macOS/Linux:

```bash
cd learnflow
chmod +x mvnw
./mvnw spring-boot:run
```

Open http://localhost:8080

## Deploy on Railway (Docker + GitHub)

1. Push this repo to GitHub (include `mvnw`, `mvnw.cmd`, and `.mvn/`).
2. In [Railway](https://railway.app): **New Project** → **Deploy from GitHub** → pick the repo.
3. Railway detects the root `Dockerfile` and builds with **Maven Wrapper** (no host Maven needed).
4. **Port:** Railway sets `PORT`; the app binds via `server.port=${PORT:8080}`.
5. **Optional MySQL (persistent data):** add a **MySQL** database in the same project, then on the **app** service add variables (use **Variable Reference** to the MySQL service in the Railway UI):

   - `SPRING_DATASOURCE_URL` = `jdbc:mysql://${{MySQL.MYSQLHOST}}:${{MySQL.MYSQLPORT}}/${{MySQL.MYSQLDATABASE}}?allowPublicKeyRetrieval=true&useSSL=false&serverTimezone=UTC`
   - `SPRING_DATASOURCE_USERNAME` = `${{MySQL.MYSQLUSER}}`
   - `SPRING_DATASOURCE_PASSWORD` = `${{MySQL.MYSQLPASSWORD}}`
   - `SPRING_JPA_HIBERNATE_DDL_AUTO` = `update`

   If you skip MySQL, the app still runs with **in-memory H2** (fine for demos; data resets when the container restarts).

More detail: [learnflow/README.md](learnflow/README.md).

# Comp 415 – Section 05  
## Multi-Container TODO API with Docker Compose  

A **Node.js + Express** web service (CRUD API for tasks) that stores data in **PostgreSQL**.  
The whole stack is defined in `docker-compose.yml`
---

## Project Structure

```bash
cs415-task-5-todo-node-app/
├── app.js
├── package.json
├── Dockerfile
├── docker-compose.yml
├── .env                  # ← secrets (git-ignored)
├── .env.example          # ← template to copy
├── .gitignore
└── README.md
```

---

## Prerequisites
* Docker & Docker Compose  
* Node.js (only for local development)  

---

## Secrets (`.env`)
Create a `.env` file from the template:

```bash
cp .env.example .env
```

Then, edit `.env` to set your desired secrets (e.g., database password).
### Example `.env` contents:
```
POSTGRES_USER=postgres
POSTGRES_PASSWORD=supersecret123
POSTGRES_DB=tododb
```

---

## Running the Application

1. Local Development (fast feedback)

```bash
# Start only the DB (Docker)
docker compose up db -d

# Install deps & run the API
npm install
npm run dev          # nodemon – auto-restart on changes
```

API available at http://localhost:3000


2. Full Docker-Compose (assignment submission)

```bash
docker compose up --build
```

Web service → http://localhost:8000
PostgreSQL runs inside its own container (db)

## API Endpoints

| Method   | URL             | Description                              | Example `curl` |
|----------|------------------|------------------------------------------|----------------|
| `GET`    | `/tasks`         | List all tasks                           | `curl http://localhost:8000/tasks` |
| `GET`    | `/tasks/:id`     | Get a single task                        | `curl http://localhost:8000/tasks/1` |
| `POST`   | `/tasks`         | Create a new task (`title` required)     | `curl -X POST -H "Content-Type: application/json" -d '{"title":"Learn Docker"}' http://localhost:8000/tasks` |
| `PUT`    | `/tasks/:id`     | Update title **or** `completed`          | `curl -X PUT -H "Content-Type: application/json" -d '{"completed":true}' http://localhost:8000/tasks/1` |
| `DELETE` | `/tasks/:id`     | Delete a task                            | `curl -X DELETE http://localhost:8000/tasks/1` |
| `GET`    | `/health`        | DB health check                          | `curl http://localhost:8000/health` |


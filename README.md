# CyberHouse – Dockerized Information Security Project

CyberHouse is a Dockerized web application developed for Information Security coursework. It consists of a React frontend, Django REST Framework backend, and SQLite database.

The project allows developers to clone and run the complete application on Windows and Linux without manually installing Python, Django, Node.js, or frontend dependencies.

## Technology Stack

| Component | Technology |
|---|---|
| Frontend | React 19, Vite |
| Backend | Django 5.1, Django REST Framework |
| Database | SQLite |
| Web Server | Nginx |
| Application Server | Gunicorn |
| Containerization | Docker |
| Orchestration | Docker Compose |
| Security Testing | SQLmap, Gobuster |

## Project Structure

```text
Dockerized_Information_Security_Project/
│
├── cyberhouse_project/
│   ├── Dockerfile
│   ├── docker-entrypoint.sh
│   ├── requirements.txt
│   └── Django backend files
│
├── frontend/
│   ├── Dockerfile
│   ├── nginx.conf
│   ├── package.json
│   ├── package-lock.json
│   └── React frontend files
│
├── .env.example
├── .dockerignore
├── .gitignore
├── docker-compose.yml
└── SQLmapcommands.txt
```

# 1. Prerequisites

You need the following software:

- Git
- Docker
- Docker Compose

**No separate installation of Python, Node.js, npm, Django, or SQLite is required.**

# 2. Installation on Windows

### Step 1: Install Git

Download Git for Windows:

https://git-scm.com/downloads/win

Install it using the default settings.

Verify:

```powershell
git --version
```

### Step 2: Install Docker Desktop

Download Docker Desktop:

https://www.docker.com/products/docker-desktop/

1. Download Docker Desktop for Windows.
2. Run the installer.
3. Select the WSL 2 backend when prompted.
4. Complete the installation.
5. Restart your computer if required.
6. Open Docker Desktop.
7. Wait until Docker Engine is running.

If WSL 2 is not installed, open PowerShell as Administrator:

```powershell
wsl --install
```

Restart Windows if requested, then open Docker Desktop.

### Step 3: Verify Docker installation

Open PowerShell or Windows Terminal:

```powershell
docker --version
docker compose version
```

Test Docker:

```powershell
docker run hello-world
```

### Step 4: Clone the repository

Open PowerShell:

```powershell
git clone https://github.com/AliRana1120/Dockerized_Information_Security_Project.git
```

### Step 5: Navigate to the project

```powershell
cd Dockerized_Information_Security_Project
```

### Step 6: Build and start the application

```powershell
docker compose up --build -d
```

Wait for the containers to initialize.

### Step 7: Verify containers

```powershell
docker compose ps
```

### Step 8: Access the application

Open your browser:

| Service | URL |
|---|---|
| Frontend | http://localhost:3000 |
| Backend | http://localhost:8000 |
| Django Admin | http://localhost:8000/admin/ |

# 3. Installation on Linux

These instructions cover Ubuntu, Debian, and Kali Linux.

### Step 1: Install Git

Open the terminal:

```bash
sudo apt update
sudo apt install git -y
```

Verify:

```bash
git --version
```

### Step 2: Install Docker

For Ubuntu and Debian, follow Docker's official installation instructions:

https://docs.docker.com/engine/install/

For Kali Linux, which is Debian-based, use the appropriate Debian-compatible Docker installation instructions and verify package compatibility with your Kali release.

Alternatively, Docker Desktop is available for supported Linux distributions:

https://docs.docker.com/desktop/setup/install/linux/

**Important:** Do not install Docker Desktop and Docker Engine unnecessarily side by side. Use one Docker environment consistently.

### Step 3: Start Docker Engine

For Linux systems using Docker Engine and systemd:

```bash
sudo systemctl enable docker
sudo systemctl start docker
```

Verify:

```bash
sudo docker --version
sudo docker compose version
```

If Docker Compose is not installed, install the Compose plugin using the official instructions:

https://docs.docker.com/compose/install/linux/

### Step 4: Configure Docker permissions (Optional)

To execute Docker commands without `sudo`:

```bash
sudo usermod -aG docker $USER
```

Apply the group change:

```bash
newgrp docker
```

Alternatively, log out and log back in.

Verify:

```bash
docker ps
```

**Security note:** Membership in the Docker group grants privileges effectively equivalent to root access. Only add trusted users.

### Step 5: Clone the repository

```bash
git clone https://github.com/AliRana1120/Dockerized_Information_Security_Project.git
```

### Step 6: Navigate to the project

```bash
cd Dockerized_Information_Security_Project
```

### Step 7: Build and start the application

```bash
docker compose up --build -d
```

### Step 8: Verify containers

```bash
docker compose ps
```

### Step 9: Access the application

Open your browser:

| Service | URL |
|---|---|
| Frontend | http://localhost:3000 |
| Backend | http://localhost:8000 |
| Django Admin | http://localhost:8000/admin/ |

# 4. Docker Management Commands

These commands work on both Windows and Linux.

### Start the application

```bash
docker compose up -d
```

### Rebuild the application

```bash
docker compose up --build -d
```

### Check running containers

```bash
docker compose ps
```

### View all logs

```bash
docker compose logs -f
```

### View backend logs

```bash
docker compose logs -f backend
```

### View frontend logs

```bash
docker compose logs -f frontend
```

### Stop the application

```bash
docker compose stop
```

### Restart the application

```bash
docker compose start
```

### Stop and remove containers

```bash
docker compose down
```

### Reset the database

```bash
docker compose down -v
docker compose up --build -d
```

**Warning:** This deletes the persistent database volume and all data stored in it.

# 5. Database Configuration

CyberHouse uses SQLite.

The database is stored inside the backend container:

```text
/data/db.sqlite3
```

Docker Compose uses a named volume to preserve database data.

```yaml
volumes:
  - cyberhouse_data:/data
```

This means database information remains available when containers are stopped or removed, provided the volume is not deleted.

# 6. Security Testing

CyberHouse can be used as a local educational environment for authorized security testing.

The project includes SQLmap and Gobuster testing examples.

## SQLmap

SQLmap is used to identify and test SQL injection vulnerabilities.

Install on Kali Linux:

```bash
sudo apt update
sudo apt install sqlmap -y
```

Verify:

```bash
sqlmap --version
```

Example tests:

```bash
sqlmap -u "http://localhost:8000/documents/" --batch
```

```bash
sqlmap -u "http://localhost:8000/documents/1/" --batch
```

For additional test cases, refer to:

`SQLmapcommands.txt`

## Gobuster

Gobuster is used for directory and file enumeration.

Install on Kali Linux:

```bash
sudo apt update
sudo apt install gobuster -y
```

Verify:

```bash
gobuster version
```

Example frontend scan:

```bash
gobuster dir -u http://localhost:3000 -w /usr/share/wordlists/dirb/common.txt
```

Example backend scan:

```bash
gobuster dir -u http://localhost:8000 -w /usr/share/wordlists/dirb/common.txt
```

If the wordlist is unavailable:

```bash
sudo apt install dirb -y
```

**Security Notice:** Perform testing only against CyberHouse or other systems for which you have explicit authorization. Keep the educational testing environment restricted to localhost.

# 7. Environment Configuration

The repository includes `.env.example` for local development configuration.

Ensure the environment file required by Docker Compose is present before starting the containers.

Development settings must not be reused in production.

Never publish actual secrets, passwords, or authentication tokens in the repository.

# 8. Troubleshooting

### Docker daemon is not running

Windows: Start Docker Desktop and wait for Docker Engine to become available.

Linux:

```bash
sudo systemctl start docker
```

### Port already in use

Check whether ports 3000 or 8000 are occupied.

Change the host-side port mapping in `docker-compose.yml` if necessary.

### Containers are not starting

```bash
docker compose logs
```

Rebuild:

```bash
docker compose down
docker compose up --build -d
```

### Frontend cannot connect to backend

Check:

```bash
docker compose ps
docker compose logs backend
docker compose logs frontend
```

Verify the Nginx reverse proxy configuration and backend health status.

### Database initialization problems

Inspect backend logs:

```bash
docker compose logs backend
```

If you intentionally want a fresh database:

```bash
docker compose down -v
docker compose up --build -d
```

This removes existing database data.

# 9. Cleaning Up

To stop the application:

```bash
docker compose down
```

To remove containers and persistent database data:

```bash
docker compose down -v
```

# 10. Author

**Muhammad Ali Rana**

GitHub: https://github.com/AliRana1120

Repository: https://github.com/AliRana1120/Dockerized_Information_Security_Project

## Project Purpose

This project was developed for academic learning, Docker-based deployment, and practical Information Security testing using SQLmap and Gobuster.

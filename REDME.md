# Interactive Nmap Scanner + Docker Lab

A simple and user-friendly interactive Bash script for running **Nmap** scans, combined with a complete Docker-based testing laboratory.

---

## Features

* Fully interactive and easy-to-use interface
* Scan type selection menu
* Suitable for beginners and cybersecurity students
* Ready-to-use Docker lab with static IP addresses
* Lightweight and easy deployment

---

## Lab Architecture

| Container  | IP Address  | Role               | Services   |
| ---------- | ----------- | ------------------ | ---------- |
| kali-admin | 172.20.0.10 | Attacker / Scanner | Kali Linux |
| user1      | 172.20.0.11 | Target 1           | Nginx      |
| user2      | 172.20.0.12 | Target 2           | Nginx      |
| user3      | 172.20.0.13 | Target 3           | Nginx      |

---

# Getting Started

## 1. Start the Docker Lab

```bash
docker-compose up -d
```

## 2. View Container Status and IP Addresses

```bash
docker-compose ps

# Show all container IP addresses
docker inspect -f '{{.Name}} - {{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' $(docker ps -q)
```

## 3. Access the Kali Admin Container

```bash
docker-compose exec kali-admin bash
```

---

# Using the Interactive Nmap Script

Inside the `kali-admin` container, run:

```bash
./nmap-interactive.sh
```

### Example

```
Target IP Address: 172.20.0.11
Scan Type: 1 (Service Version Detection)
Additional Options: -T4 -v
```

---

# Available Scan Types

### 1. Service Version Detection

```bash
nmap -sV <target>
```

### 2. Specific Port Scan

```bash
nmap -p <ports> <target>
```

### 3. Full Port Scan

```bash
nmap -p- <target>
```

### 4. Aggressive Scan

```bash
nmap -A <target>
```

### 5. UDP Scan

```bash
nmap -sU <target>
```

### 6. OS Detection + Scripts + Versions

```bash
nmap -sV -O -sC <target>
```

### 7. Custom Scan

Run any custom Nmap options you need.

---

# Docker Management Commands

| Command                  | Description                |
| ------------------------ | -------------------------- |
| `docker-compose up -d`   | Start the lab              |
| `docker-compose stop`    | Stop all containers        |
| `docker-compose down`    | Stop and remove containers |
| `docker-compose ps`      | Show running containers    |
| `docker-compose restart` | Restart all containers     |

---

# Requirements

* Docker
* Docker Compose
* Linux Operating System (Kali Linux recommended)
* Minimum 2 GB RAM

---

# Project Structure

```text
.
├── docker-compose.yml
├── nmap-interactive.sh
├── README.md
└── targets/
    ├── user1
    ├── user2
    └── user3
```

---

# Educational Use Only

⚠️ **Warning**

This project is intended for educational and laboratory purposes only.

Only scan systems, networks, or devices that you own or have explicit authorization to test. Unauthorized scanning may violate laws, regulations, or organizational policies.

---

## Version

**Version:** 1.0

**Year:** 2026

---

## License

This project is released under the MIT License.

Feel free to modify, distribute, and use it for educational purposes.

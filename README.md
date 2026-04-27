# 🤖 Autobot

> A bash automation tool that sets up ready-to-use development environments for Machine Learning, Cybersecurity, and Software Engineering stacks on Linux/WSL.

---

## 📋 Table of Contents

- [Overview](#overview)
- [Supported Stacks](#supported-stacks)
- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
- [What Gets Installed](#what-gets-installed)
- [Logging](#logging)
- [Contributing](#contributing)
- [License](#license)

---

## Overview

Setting up a development environment from scratch is tedious and error-prone. **Autobot** eliminates that friction by automating the entire process with a single script.

Just run it, pick your stack, and let Autobot handle the rest by installing packages, configuring tools, and verifying every installation so you know exactly what succeeded and what didn't.

Built for **Ubuntu / WSL (Windows Subsystem for Linux)**.

---

## Supported Stacks

| Letter | Stack | Description |
|--------|-------|-------------|
| `M` | Machine Learning | Python data science and ML environment |
| `C` | Cybersecurity | Pentesting and security research tools |
| `S` | Software Engineering | Full-stack web development environment |

---

## Requirements

- Ubuntu 20.04+ or WSL2 with Ubuntu
- `sudo` privileges
- Internet connection
- `bash` (pre-installed on all Ubuntu systems)

---

## Installation

```bash
# Clone the repository
git clone https://github.com/QFlames/autobot.git

# Navigate into the project
cd autobot

# Make the script executable
chmod +x autobot.sh
```

---

## Usage

```bash
./autobot.sh
```

You will be greeted with a prompt:

```
Hello there User. Nice to meet you! I am autobot, and I am an automation
system that sets up your development environment. Choose from one of the
available stacks using the designated letters:

1. Machine Learning (M)
2. Cybersecurity (C)
3. Software Engineering (S)
```

Enter the letter for your desired stack and Autobot takes care of the rest.

---

## What Gets Installed

### 🧠 Machine Learning (`M`)
- **Python 3** + pip + venv
- **Data science libraries** — NumPy, Pandas, Matplotlib, Seaborn, Scikit-learn
- **Notebook environment** — JupyterLab, Jupyter Notebook
- **Computer vision & ML** — OpenCV, XGBoost, LightGBM
- **Git**

### 🔐 Cybersecurity (`C`)
- **Core tools** — Git, curl, wget, net-tools
- **Web security** — Nikto, Dirb, SQLMap
- **Python** + pip
- **Python libraries** — Requests, Scapy, Pwntools
- **Exploitation framework** — Metasploit
- **Forensics** — Binwalk, Foremost, Steghide
- **Wordlists**

### 💻 Software Engineering (`S`)
- **Core tools** — Git, curl, wget, build-essential
- **Node.js (LTS)** + npm
- **Global Node packages** — Nodemon, TypeScript, ts-node, ESLint, Prettier
- **Python 3** + pip + venv
- **Databases** — PostgreSQL, MySQL, SQLite3
- **Containerization** — Docker CE
- **VS Code** — WSL extension guidance included

---

## Logging

All output is automatically saved to `autobot_log.txt` in the project directory. If any installation fails, the failed packages are collected and reported at the end of the run so you know exactly what to follow up on.

```
----- git installed successfully -----
 nodejs installation failed !
...
the uninstalled programs are: nodejs
```

---

## Contributing

Contributions are welcome! If you want to add a new stack or improve existing ones:

1. Fork the repository
2. Create a feature branch
```bash
git checkout -b feature/new-stack
```
3. Make your changes and commit
```bash
git commit -m "Add: new stack for <name>"
```
4. Push and open a Pull Request against the `development` branch

---

## License

This project is licensed under the **MIT License** — feel free to use, modify, and distribute it.

---

<p align="center">Built with 🔥 by <a href="https://github.com/QFlames">QFlames</a></p>

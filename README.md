# DhakaFlix Stremio Addon

> **Note:** This addon only works with ISPs that provide **DhakaFlix FTP access (BDIX)** in Bangladesh.

A Stremio addon that provides access to DhakaFlix (BDIX) content including series, anime, and movies.

---

## Prerequisites

Before you begin, ensure you have the following installed on your system:

- **Node.js** - [Download here](https://nodejs.org/)
- **npm** (comes with Node.js)
- **Git** - [Download here](https://git-scm.com/)
- *(Optional)* **Docker** - [Get Docker](https://docs.docker.com/get-docker/) (for containerized setup)

---

## Installation Setup (Manual)

### 1. Clone the Repository

```bash
git clone https://github.com/Niloy-Sarker/dhakaflix-stremio-addon.git
cd dhakaflix-stremio-addon
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Run the Addon

```bash
node index.js
```

The addon will start on port **7001** by default. You’ll see output similar to:

```
===================================================
- Install URL in Stremio: http://localhost:7001/manifest.json
===================================================
```

### 4. Install in Stremio

1. Copy the install URL from the terminal output
2. Open **Stremio**
3. Go to **Settings → Addons**
4. Click **Add Addon** and paste the URL:
   `http://localhost:7001/manifest.json`
5. Click **Install**

---

## Run with Docker (Recommended)

You can also build and run this addon using Docker for easier deployment.

### 1. Build the Docker Image Locally

```bash
docker build -t ghcr.io/niloy-sarker/dhakaflix-stremio-addon:latest .
```

### 2. Run the Container

```bash
docker run -d -p 7001:7001 ghcr.io/niloy-sarker/dhakaflix-stremio-addon:latest
```

Now open in your browser:

```
http://localhost:7001/manifest.json
```

### 3. Use Prebuilt Image from GitHub Registry

If you don’t want to build locally, pull the latest published image:

```bash
docker pull ghcr.io/niloy-sarker/dhakaflix-stremio-addon:latest
```

Then run it:

```bash
docker run -d -p 7001:7001 ghcr.io/niloy-sarker/dhakaflix-stremio-addon:latest
```

---

## Project Structure

```
├── addon.json          # Addon manifest configuration
├── index.js            # Main entry point
├── server.js           # Addon server implementation
├── package.json        # Node.js dependencies and scripts
├── Dockerfile          # Docker build configuration
├── .github/workflows/  # GitHub Actions for build and publish
└── README.md           # This file
```

---

**Maintainer:** [Niloy Sarker](https://github.com/Niloy-Sarker)

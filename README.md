# Static Site Deployment with Nginx and rsync

Setting up a remote Linux server to serve a static website with **Nginx**, and deploying updates from a local machine using **`rsync`** over SSH via a `deploy.sh` script.

> Project URL: https://roadmap.sh/projects/static-site-server

## What this project does

```
Local machine (site files)  ──rsync over SSH──▶  Remote server (Nginx serves them)
```

A static site (HTML, CSS, image) lives locally. Running `./deploy.sh` uses `rsync` to sync the files to the server's Nginx web root. Nginx then serves the site at the server's IP address.

## Project structure

```
.
├── site/
│   ├── index.html      # the web page
│   ├── style.css       # styling
│   └── logo.svg        # an image
├── deploy.sh           # rsync deployment script
└── README.md
```

## Steps

### 1. Set up the server and SSH

A remote Linux server (AWS EC2, Ubuntu) with SSH access and the security group allowing inbound HTTP (port 80) and SSH (port 22).

### 2. Install and configure Nginx

On the server:

```bash
sudo apt update
sudo apt install -y nginx
sudo systemctl enable --now nginx
```

Nginx serves files from `/var/www/html/` by default. Visiting the server's IP in a browser shows the default Nginx page until we deploy our own.

### 3. Build the static site locally

`site/` contains `index.html`, `style.css`, and `logo.svg` — a simple styled page.

### 4. Deploy with rsync

The `deploy.sh` script syncs the local `site/` folder to the server's web root:

```bash
rsync -avz --delete -e "ssh -i ~/.ssh/aws_key1" ./site/ ubuntu@SERVER_IP:/var/www/html/
```

What the flags mean:
- `-a` — archive mode (preserves permissions, timestamps, etc.)
- `-v` — verbose (show what's being transferred)
- `-z` — compress data during transfer (faster)
- `--delete` — remove files on the server that no longer exist locally (keeps it in sync)
- `-e "ssh -i ..."` — use SSH with a specific key for the connection

### 5. Run the deployment

```bash
chmod +x deploy.sh    # make it executable (first time only)
./deploy.sh
```

Then visit `http://SERVER_IP` to see the site.

## Why rsync?

`rsync` only transfers the parts of files that have **changed**, rather than re-uploading everything. This makes deployments fast and bandwidth-efficient — far better than copying the whole site each time. It's a standard tool for deploying static sites and syncing files between machines.

## Concepts learned

- Installing and configuring **Nginx** to serve a static site
- The Nginx web root (`/var/www/html/`)
- Using **`rsync`** to sync local files to a remote server over SSH
- Writing a reusable **deployment script** (`deploy.sh`)
- Efficient, incremental deployments

---

*A web server and deployment project from my DevOps learning journey.*

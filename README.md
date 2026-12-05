# 🐳 Dockerized Portfolio Site

My personal portfolio page, packaged as my **own Docker image** and served by **nginx**.

This is my first hands-on Docker project on my way to becoming a DevOps / Cloud engineer.
The goal: understand the full path from a recipe (`Dockerfile`) to a running container that serves a web page,
and then grow the same project step by step: Docker Hub, CI/CD, Kubernetes and the cloud.

---

## 🧭 How it works

```
Dockerfile + index.html  ──docker build──▶  portfolio-site:v1  ──docker run──▶  container  ──▶  http://localhost:8091
     (recipe)                                 (image)                      (running)          (browser)
```

1. **`FROM nginx`**: start from the official nginx web server image
2. **`COPY index.html ...`**: replace nginx's default "Welcome to nginx!" page with my portfolio page
3. **`docker build`** turns the recipe into an image
4. **`docker run`** starts a container from that image and maps a port so the browser can reach it

---

## 📁 Project structure

```
dockerized-portfolio-site/
├── Dockerfile    # recipe for the image
├── index.html    # the portfolio page nginx serves
└── README.md
```

---

## 🚀 Run it yourself

```bash
# 1. Clone the repo
git clone https://github.com/afzaal-hanif/dockerized-portfolio-site.git
cd dockerized-portfolio-site

# 2. Build the image
docker build -t portfolio-site:v1 .

# 3. Run a container (laptop port 8091 -> container port 80)
docker run -d --name portfolio -p 8091:80 portfolio-site:v1
```

Then open **http://localhost:8091** in your browser.

Useful commands:

```bash
docker ps                    # is the container running?
docker logs portfolio        # access log: every request with its status code
docker stop portfolio        # stop it
docker rm portfolio          # remove it
```

---

## 💡 What I learned

- The difference between an **image** (packaged, not running) and a **container** (a running instance of an image)
- How the **Docker client** sends commands to the **Docker daemon**, which pulls images from **Docker Hub** when they are not available locally
- **Port mapping** (`-p host:container`) and why a container is unreachable without it
- Reading **container logs** and HTTP status codes (`200`, `404`) to troubleshoot
- Reading build errors: `COPY failed: file not found` meant my `index.html` didn't exist yet

---

## 🔜 Roadmap

- [ ] Build a `v2` to practise image versioning
- [ ] Push the image to **Docker Hub**
- [ ] Automate the build with **GitHub Actions**
- [ ] Deploy it to **Kubernetes** with a Deployment and a Service
- [ ] Run it on **Azure**

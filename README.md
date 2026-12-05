# 🍛 Graz Biryani House

A tiny static website packaged as my **own Docker image**, served by **nginx**.

This is my first hands-on Docker project on my way to becoming a DevOps / Cloud engineer.
The goal: understand the full path from a recipe (`Dockerfile`) to a running container that serves a web page.

---

## 🧭 How it works

```
Dockerfile + index.html  ──docker build──▶  graz-biryani-house:v1  ──docker run──▶  container  ──▶  http://localhost:8091
     (recipe)                                    (image)                         (running)          (browser)
```

1. **`FROM nginx`**: start from the official nginx web server image
2. **`COPY index.html ...`**: replace nginx's default "Welcome to nginx!" page with my own homepage
3. **`docker build`** turns the recipe into an image
4. **`docker run`** starts a container from that image and maps a port so the browser can reach it

---

## 📁 Project structure

```
graz-biryani-house/
├── Dockerfile    # recipe for the image
├── index.html    # the page nginx serves
└── README.md
```

---

## 🚀 Run it yourself

```bash
# 1. Clone the repo
git clone https://github.com/afzaal-hanif/graz-biryani-house.git
cd graz-biryani-house

# 2. Build the image
docker build -t graz-biryani-house:v1 .

# 3. Run a container (laptop port 8091 -> container port 80)
docker run -d --name biryani-house -p 8091:80 graz-biryani-house:v1
```

Then open **http://localhost:8091** in your browser.

Useful commands:

```bash
docker ps                          # is the container running?
docker logs biryani-house          # access log: every request with its status code
docker stop biryani-house          # stop it
docker rm biryani-house            # remove it
```

---

## 💡 What I learned

- The difference between an **image** (packaged, not running) and a **container** (a running instance of an image)
- How the **Docker client** sends commands to the **Docker daemon**, which pulls images from **Docker Hub** when they are not available locally
- **Port mapping** (`-p host:container`) and why a container is unreachable without it
- Reading **container logs** and HTTP status codes (`200`, `404`) to troubleshoot
- Reading build errors: `COPY failed: file not found` meant my `index.html` didn't exist yet

---

## 🔜 Next steps

- [ ] Build a `v2` with an updated page to practise image versioning
- [ ] Push the image to **Docker Hub**
- [ ] Automate the build with **GitHub Actions**
- [ ] Deploy it to **Kubernetes** with a Deployment and a Service

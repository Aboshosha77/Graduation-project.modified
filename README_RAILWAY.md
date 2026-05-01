# Deploying AccidentDetectionSysrem to Railway

This guide shows a minimal way to deploy the ASP.NET 7.0 project `AccidentDetectionSysrem` to Railway using Docker.

Prerequisites
- A Railway account and the Railway CLI installed (optional but recommended).
- Docker installed locally for building images.
- The repository contains a working .NET 7 project at `AccidentDetectionSysrem/`.

Steps (Railway Docker deploy)

1. Build a Docker image locally (optional test):

```bash
docker build -t accident-detection:latest .
docker run -e PORT=80 -p 8080:80 accident-detection:latest
```

2. Push to a registry (Docker Hub or GitHub Container Registry) then connect to Railway:

- Tag and push to Docker Hub:

```bash
docker tag accident-detection:latest yourdockerhubuser/accident-detection:latest
docker push yourdockerhubuser/accident-detection:latest
```

- In Railway, create a new project and choose the Docker deploy option. Point it at your image in Docker Hub or GitHub Container Registry.

3. Alternatively, use Railway CLI with a Dockerfile (Railway will build the image for you):

```bash
railway init
railway up --dockerfile ./Dockerfile
```

Notes
- The Dockerfile sets ASPNETCORE_URLS from the `PORT` env var Railway provides at runtime.
- If your app uses connection strings or secrets, add them in Railway project's Environment tab.

Support
If you want, I can add a GitHub Actions workflow to build and push the image automatically on push to `main`/`master`.

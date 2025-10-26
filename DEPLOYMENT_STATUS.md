# Deployment Status

## ✅ Current Deployment

- **Container Name:** flask-auto-pipeline
- **Status:** Running
- **Image:** macncheese9/flask-auto-pipeline:latest
- **Port:** 5001 (http://localhost:5001)
- **Deployment Method:** Automated via `deploy/deploy.sh`

## 📦 Docker Image Info

- **Registry:** Docker Hub
- **Repository:** macncheese9/flask-auto-pipeline
- **Tag:** latest
- **Digest:** sha256:c8cd97e6f5a881fcb8307a9579d538745b44ce391ac39d1d3c98f5ba57b0ea03

## 🔧 Quick Commands

```bash
# View logs
docker logs flask-auto-pipeline

# Stop deployment
docker stop flask-auto-pipeline
docker rm flask-auto-pipeline

# Redeploy
bash deploy/deploy.sh

# Restart container
docker restart flask-auto-pipeline
```

## 🚀 Next Deployment

When you push new code:
1. Build new image: `docker build -t macncheese9/flask-auto-pipeline:latest app/`
2. Push to Docker Hub: `docker push macncheese9/flask-auto-pipeline:latest`
3. Run deploy script: `bash deploy/deploy.sh`

The script will automatically:
- Pull latest image
- Stop old container
- Start new container


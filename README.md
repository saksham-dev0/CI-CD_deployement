# Flask Automated Deployment Pipeline

A simple Flask application with automated deployment to Docker Hub.

## 🚀 Quick Start

### Run Locally
```bash
cd app
python app.py
```
Visit: **http://localhost:5001**

### Run with Docker
```bash
cd app
docker build -t macncheese9/flask-auto-pipeline:latest .
docker run -p 5001:5001 macncheese9/flask-auto-pipeline:latest
```

### Deploy (Automated)
```bash
bash deploy/deploy.sh
```

## 📦 What's Included

- **Flask App** (`app/app.py`) - Simple web server
- **Dockerfile** - Container configuration
- **Deployment Script** (`deploy/deploy.sh`) - Automated deployment

## 🎯 Next Steps

### 1. **Set Up CI/CD with GitHub Actions**
Create `.github/workflows/deploy.yml`:
```yaml
name: Deploy to Docker Hub

on:
  push:
    branches: [ main, master ]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Login to Docker Hub
        uses: docker/login-action@v2
        with:
          username: ${{ secrets.DOCKER_USERNAME }}
          password: ${{ secrets.DOCKER_PASSWORD }}
      
      - name: Build and push
        uses: docker/build-push-action@v4
        with:
          context: ./app
          push: true
          tags: macncheese9/flask-auto-pipeline:latest
      
      - name: Deploy
        run: |
          echo "${{ secrets.SSH_PRIVATE_KEY }}" > deploy_key
          chmod 600 deploy_key
          ssh -i deploy_key user@your-server 'bash -s' < deploy/deploy.sh
```

### 2. **Test Your App**
```bash
# Test locally
curl http://localhost:5001

# Test running container
docker exec -it flask-auto-pipeline curl localhost:5001
```

### 3. **Add Environment Variables**
Update `app.py` to use environment variables:
```python
import os

@app.route('/')
def home():
    env = os.getenv('ENVIRONMENT', 'production')
    return f"🚀 Automated Deployment Pipeline Working! ({env})"
```

### 4. **Add Health Check**
Add to `Dockerfile`:
```dockerfile
HEALTHCHECK --interval=30s --timeout=3s \
  CMD curl -f http://localhost:5001/ || exit 1
```

## 📝 Deployment Workflow

1. **Build & Push:**
   ```bash
   docker build -t macncheese9/flask-auto-pipeline:latest app/
   docker push macncheese9/flask-auto-pipeline:latest
   ```

2. **Deploy:**
   ```bash
   bash deploy/deploy.sh
   ```

## 🌐 Access

- **Local:** http://localhost:5001
- **Production:** Update `deploy/deploy.sh` with your server details

Deploy -> curl http://localhost:5001 -> docker logs flask-auto-pipeline
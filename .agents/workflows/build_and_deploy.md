# Build and Deploy Workflow
---
description: Build Docker image and push to Google Artifact Registry, then optionally deploy to Cloud Run
---

1. **Configure variables** – Edit `build_and_push.ps1` and replace the placeholder values (`YOUR_GCP_PROJECT_ID`, `YOUR_REGION`, `YOUR_REPO_NAME`) with your actual GCP project details.

2. **Authenticate with GCP** – Ensure you are logged in to the Google Cloud SDK:
   ```powershell
   gcloud auth login
   gcloud config set project YOUR_GCP_PROJECT_ID
   ```

3. **Install Docker credential helper** (if not already installed):
   ```powershell
   gcloud components install docker-credential-gcr
   ```

// turbo
4. **Run the build & push script** – Execute the PowerShell script to build the Docker image and push it to Artifact Registry:
   ```powershell
   ./build_and_push.ps1
   ```

5. **(Optional) Deploy to Cloud Run** – After the image is pushed, you can deploy it with:
   ```powershell
   gcloud run deploy cloud-run-demo \
       --image $region-docker.pkg.dev/$projectId/$repoName/cloud-run-demo:latest \
       --platform managed \
       --region $region \
       --allow-unauthenticated
   ```

**Note:** The workflow assumes you have Docker and the Google Cloud SDK installed on your machine. The `// turbo` annotation on step 4 means the assistant may auto‑run the command if safe.

# PowerShell script to build Docker image and push to Google Artifact Registry
# Prerequisites:
#   - gcloud SDK installed and authenticated
#   - Docker installed
#   - Set the following variables accordingly
$projectId = "YOUR_GCP_PROJECT_ID"
$region = "YOUR_REGION" # e.g., us-central1
$repoName = "YOUR_REPO_NAME" # Artifact Registry repository name
$imageName = "cloud-run-demo" # Desired image name

# Construct full image URI
$fullImage = "$region-docker.pkg.dev/$projectId/$repoName/$imageName:latest"

Write-Host "Building Docker image..."
# Build the Docker image
docker build -t $fullImage .

if ($LASTEXITCODE -ne 0) {
    Write-Error "Docker build failed. Exiting."
    exit $LASTEXITCODE
}

Write-Host "Configuring Docker to use gcloud credential helper..."
# Configure Docker to authenticate with GCP Artifact Registry
# This command updates Docker's credential helper for the region
# Ensure gcloud component for auth is installed: gcloud components install docker-credential-gcr
# Then run:
gcloud auth configure-docker $region-docker.pkg.dev

Write-Host "Pushing Docker image to Artifact Registry..."
# Push the image
docker push $fullImage

if ($LASTEXITCODE -ne 0) {
    Write-Error "Docker push failed. Exiting."
    exit $LASTEXITCODE
}

Write-Host "Image successfully pushed to $fullImage"
# Optionally, you can deploy to Cloud Run using gcloud run deploy
# Example (uncomment and set appropriate flags):
# gcloud run deploy $imageName --image $fullImage --platform managed --region $region --allow-unauthenticated

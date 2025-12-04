Write-Host "=== Starting DevOps Assignment Deployment ==="

# 1. Start the VM
Write-Host "=== Running Vagrant Up ==="
vagrant up

# 2. SSH into the VM and build + deploy using Bazel and Helm
Write-Host "=== Building App with Bazel ==="
vagrant ssh -c "cd /home/vagrant/app && bazel build //:app"

Write-Host "=== Deploying App to k3s via Helm ==="
vagrant ssh -c "
  cd /home/vagrant/app/helm &&
  helm upgrade --install nice-app . --namespace default
"

# 3. Open Chrome to the HTTPS domain
Write-Host "=== Opening Chrome ==="
Start-Process "chrome.exe" "https://nice-assignment.local"

Write-Host "=== Done! ==="

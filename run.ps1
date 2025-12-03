Write-Host "=== Starting Vagrant VM ==="
vagrant up

Write-Host "=== Building app with Bazel inside the VM ==="
vagrant ssh -c "cd /home/vagrant/app && bazel build //app:container"

Write-Host "=== Generating TLS certificates ==="
vagrant ssh -c "cd /home/vagrant/chart/scripts && python3 generate_tls.py"

Write-Host "=== Deploying app to k3s with Helm ==="
vagrant ssh -c "cd /home/vagrant/chart && helm uninstall nice --ignore-not-found && helm install nice ."

Write-Host "=== Opening browser ==="
Start-Process "chrome.exe" "https://nice-assignment.local"

Write-Host "=== Deployment complete! ==="

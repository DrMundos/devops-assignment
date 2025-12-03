Vagrant.configure("2") do |config|

  # Base operating system
  config.vm.box = "rockylinux/9"

  # VM resources
  config.vm.provider "virtualbox" do |vb|
    vb.memory = "4096"
    vb.cpus = 2
  end

  # VM hostname
  config.vm.hostname = "devops-assignment"

  # Sync the local "app" folder into the VM
  config.vm.synced_folder "./app", "/home/vagrant/app"

  # Forward essential ports for k3s and ingress
  config.vm.network "forwarded_port", guest: 6443, host: 6443   # Kubernetes API
  config.vm.network "forwarded_port", guest: 80, host: 8080     # HTTP
  config.vm.network "forwarded_port", guest: 443, host: 8443    # HTTPS

  # Provisioning script (we will create "provision.sh" next)
  config.vm.provision "shell", path: "provision.sh"
end

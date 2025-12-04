Vagrant.configure("2") do |config|

  # Base OS
  config.vm.box = "generic/rocky9"

  # VM Resources
  config.vm.provider "virtualbox" do |vb|
    vb.memory = "8192"    
    vb.cpus = 4
  end

  # Hostname
  config.vm.hostname = "devops-assignment"

  # Sync app folder
  config.vm.synced_folder "./app", "/home/vagrant/app"

  # Private network for ingress domain
  config.vm.network "private_network", ip: "192.168.56.10"

  # (Optional) Forwarded ports for debugging:
  config.vm.network "forwarded_port", guest: 80, host: 8080
  config.vm.network "forwarded_port", guest: 443, host: 8443
  config.vm.network "forwarded_port", guest: 6443, host: 6443

  # Provision script
  config.vm.provision "shell", path: "provision.sh"

end

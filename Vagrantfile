Vagrant.configure("2") do |config|
  # --- Base image ---
  config.vm.box = "generic/rocky8"
  config.vm.box_version = "4.2.16"

  # --- Hostname ---
  config.vm.hostname = "devops-assignment"

  # --- Provider settings ---
  config.vm.provider "virtualbox" do |vb|
    vb.memory = 8096
    vb.cpus = 4
  end

  # --- Sync FULL project directory (IMPORTANT!) ---
  # This ensures Bazel, MODULE.bazel, BUILD, chart/, provision.sh, etc. exist in the VM.
  config.vm.synced_folder ".", "/home/vagrant/devops-assignment",

    owner: "vagrant",
    group: "vagrant",
    mount_options: ["dmode=775,fmode=664"]

  # --- Private network for ingress ---
  config.vm.network "private_network", ip: "192.168.56.10"

  # --- Optional forwarded ports ---
  config.vm.network "forwarded_port", guest: 80, host: 8080
  config.vm.network "forwarded_port", guest: 443, host: 8443
  config.vm.network "forwarded_port", guest: 6443, host: 6443

  # --- Provision script (installs k3s, Bazel, builds app, etc.) ---
  config.vm.provision "shell", path: "provision.sh"
end

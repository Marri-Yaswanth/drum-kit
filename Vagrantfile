Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/focal64"

  # Web VM
  config.vm.define "web" do |web|
    web.vm.hostname = "web.local"
    web.vm.network "private_network", ip: "192.168.33.10"
    web.vm.synced_folder ".", "/vagrant", type: "rsync", rsync__auto: true
    web.vm.provision "shell", inline: <<-SHELL
      set -e
      apt-get update -y
      apt-get install -y puppet
      # Run puppet from the synced modules directory
      puppet apply --modulepath=/vagrant/modules -e "include drumkit::web"
    SHELL
  end

  # Nagios VM
  config.vm.define "nagios" do |nagios|
    nagios.vm.hostname = "nagios.local"
    nagios.vm.network "private_network", ip: "192.168.33.11"
    nagios.vm.synced_folder ".", "/vagrant", type: "rsync", rsync__auto: true
    nagios.vm.provision "shell", inline: <<-SHELL
      set -e
      apt-get update -y
      apt-get install -y puppet
      puppet apply --modulepath=/vagrant/modules -e "include drumkit::nagios"
    SHELL
  end
end

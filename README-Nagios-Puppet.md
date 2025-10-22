# Nagios + Puppet integration example (local Vagrant test)

What I added
- `Vagrantfile` — spins up two Ubuntu VMs: `web` (192.168.33.10) and `nagios` (192.168.33.11).
- `modules/drumkit` — small Puppet module with classes `drumkit::web` (installs nginx and deploys your site files from the synced folder) and `drumkit::nagios` (installs nagios3 and drops a simple HTTP service config).

Assumptions
- You want a local test environment to demonstrate Puppet provisioning + Nagios monitoring.
- Guest OS: Ubuntu 20.04 LTS (box `ubuntu/focal64`).
- Vagrant and VirtualBox are installed on your host machine.
- The workspace root contains your site files (`index.html`, `styles.css`, `images/`, `sounds/`). Those will be synced to `/vagrant` inside the VMs and the web server serves them from `/var/www/html`.

How to try it
1. From your project root, run:

```bash
vagrant up
```

2. Vagrant will create two VMs and run `puppet apply` on each. The `web` VM will install nginx and serve the files in the project. The `nagios` VM will install `nagios3` and add a config to check HTTP on `192.168.33.10`.

3. Open the web VM from your host at http://192.168.33.10 to verify the site serves.

4. The Nagios web UI (if installed and accessible) is typically at http://192.168.33.11/nagios3 — check there to see the service status.

Notes and next steps
- This is a minimal example for local testing. For production you'd use real Puppet master/agents or a control repo, better Nagios configuration management, TLS, and firewall rules.
- Alternatives: Use Docker Compose (nagios + web) for quicker local testing. Use NRPE or check_by_ssh for production host checks.
- If you want I can: switch to Ubuntu 22.04, use puppet agent/master flow, or set up NRPE checks.

class drumkit::nagios {
  # Install Nagios and plugins
  package { ['nagios3', 'nagios-nrpe-plugin', 'monitoring-plugins-basic']:
    ensure => installed,
  }

  service { 'nagios3':
    ensure => running,
    enable => true,
    require => Package['nagios3'],
  }

  file { '/etc/nagios3/conf.d/web.cfg':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('/vagrant/modules/drumkit/templates/web.cfg.erb'),
    require => Package['nagios3'],
    notify  => Service['nagios3'],
  }

  # Allow Nagios web interface to be reachable on port 80
  package { 'apache2': ensure => installed }

  service { 'apache2': ensure => running, enable => true, require => Package['apache2'] }
}

class drumkit::web {
  package { 'nginx':
    ensure => installed,
  }

  service { 'nginx':
    ensure => running,
    enable => true,
    require => Package['nginx'],
  }

  # Deploy the project index.html and assets from the synced /vagrant folder
  file { '/var/www/html':
    ensure  => directory,
    owner   => 'www-data',
    group   => 'www-data',
    recurse => true,
  }

  file { '/var/www/html/index.html':
    ensure  => file,
    owner   => 'www-data',
    group   => 'www-data',
    source  => '/vagrant/index.html',
    require => Package['nginx'],
  }

  file { '/var/www/html/styles.css':
    ensure  => file,
    owner   => 'www-data',
    group   => 'www-data',
    source  => '/vagrant/styles.css',
    require => Package['nginx'],
  }

  # Copy images and sounds folder if present
  file { '/var/www/html/images':
    ensure  => directory,
    recurse => true,
    source  => '/vagrant/images',
    owner   => 'www-data',
    group   => 'www-data',
    require => Package['nginx'],
  }

  file { '/var/www/html/sounds':
    ensure  => directory,
    recurse => true,
    source  => '/vagrant/sounds',
    owner   => 'www-data',
    group   => 'www-data',
    require => Package['nginx'],
  }
}

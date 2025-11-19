# Install Apache2
package { 'apache2':
  ensure => installed,
}

# Install PHP
package { 'php':
  ensure  => installed,
  require => Package['apache2'],
  notify  => Service['apache2'],
}

# Install Additional PHP Components
package { 'libapache2-mod-php':
  ensure  => installed,
  require => Package['php'],
  notify  => Service['apache2'],
}

package { 'php-cli':
  ensure  => installed,
  require => Package['php'],
  notify  => Service['apache2'],
}

package { 'php-mysql':
  ensure  => installed,
  require => Package['php'],
  notify  => Service['apache2'],
}

# Deploy phpinfo.php
file { '/var/www/html/phpinfo.php':
  source  => '/home/YOURUSERNAME/jea_inet4031_puppet_lab9/phpinfo.php',
  require => Package['apache2'],
  notify  => Service['apache2'],
}

# Apache Service
service { 'apache2':
  ensure  => running,
  enable  => true,
  require => [Package['apache2'], Package['php']],
}

# Install MariaDB (MySQL)
package { 'mariadb-server':
  ensure  => installed,
}

service { 'mariadb':
  ensure  => running,
  enable  => true,
  require => Package['mariadb-server'],
}

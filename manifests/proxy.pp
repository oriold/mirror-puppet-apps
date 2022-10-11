# Configure a Proxy
class apps::proxy (
  $proxy_tor           = undef,
  $proxy_https         = undef,
  $squid_debug         = undef,
  $squid_cache_dir     = '/var/cache/squid',
  $squid_cache_size    = '2048',
  $squid_outgoing_ipv4 = undef,
  $squid_outgoing_ipv6 = undef,
  $squid_owner         = 'squid',
  $squid_package       = undef,

) inherits apps {

  # HTTP proxy
  package { $squid_package :
    ensure => installed,
  }

  service { 'squid' :
    ensure  => running,
    enable  => true,
    require => File["${squid_cache_dir}/00"],
  }

  file { '/etc/squid/squid.conf' :
    owner   => root,
    group   => root,
    mode    => '0644',
    content => template('apps/squid.conf.erb'),
    notify  => Service['squid'],
  }

  file { "${squid_cache_dir}/00" :
    ensure  => directory,
    owner   => $squid_owner,
    group   => $squid_owner,
    mode    => '0750',
    require => [
      Package["${squid_package}"],
      File['/etc/squid/squid.conf'],
    ],
  }

  exec { 'create_squid_cache' :
    command => '/usr/sbin/squid -z > /dev/null 2>&1',
    creates => "${squid_cache_dir}/00",
    cwd     => '/root',
  }
}

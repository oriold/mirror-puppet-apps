
# Install a docker server
class apps::docker (
  $docker_packages = undef,
  
) inherits apps {

  package { $docker_packages :
    ensure => installed,
  }

  service { 'docker' :
    ensure  => running,
    enable  => true,
    require => Package['docker'],
  }
  
}

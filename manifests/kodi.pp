
# Configure a Kodi station
class apps::kodi (
  $kodi_packages = undef,

) inherits apps {

  package { $kodi_packages :
    ensure => installed,
  }

}

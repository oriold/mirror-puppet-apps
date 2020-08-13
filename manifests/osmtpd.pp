
# Configure an OpenSMTPd relay
class apps::osmtpd (
  $smtp_relay_url = undef,

) inherits apps {

  # SMTP
  case $facts['os']['family'] {

    'OpenBSD' : {
      $smtpd_config_dir = '/etc/mail'
      $localhost        = 'lo0'
    }

    'Gentoo' : {
      $smtpd_config_dir = '/etc/smtpd'
      $localhost        = 'localhost'

      file { '/etc/portage/package.accept_keywords/opensmtpd' :
        owner   => root,
        group   => root,
        mode    => '0644',
        content => 'mail-mta/opensmtpd ~amd64\nnet-libs/libasr ~amd64',
      }
      
      package { 'mail-mta/opensmtpd' :
        ensure  => installed,
        require => File['/etc/portage/package.accept_keywords/opensmtpd'],
      }
    }

    default: {
      $smtpd_config_dir = '/etc/smtpd'
      $localhost        = 'localhost'
      
      package { 'opensmtpd'  :
        ensure => installed,
      }
    }
  }
  
  service { 'smtpd' :
    ensure  => running,
    enable  => true,
    require => File["$smtpd_config_dir/secrets"],
  }
  
  file { "$smtpd_config_dir/smtpd.conf" :
    owner   => root,
    group   => 0,
    mode    => '0644',
    content => template('apps/smtpd.conf.erb'),
    notify  => Service['smtpd'],
  }
  ->
  file { "$smtpd_config_dir/secrets" :
    owner  => root,
    group  => 0,
    mode   => '0640',
    source => 'puppet:///modules/apps/smtpd.secrets',
  }
}

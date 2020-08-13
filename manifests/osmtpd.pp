
# Configure an OpenSMTPd relay
class apps::osmtpd (
  $smtp_relay_url = undef,

) inherits apps {

  # SMTP
  unless $facts['os']['family'] != 'OpenBSD' {
    package { 'opensmtpd'  :
      ensure => installed,
    }
  }

  service { 'smtpd' :
    ensure  => running,
    enable  => true,
    require => [
      Package['opensmtpd'],
      File['/etc/smtpd/secrets'],
    ],
  }
  
  file { '/etc/smtpd/smtpd.conf' :
    owner   => root,
    group   => root,
    mode    => '0644',
    content => template('apps/smtpd.conf.erb'),
    require => Package['opensmtpd'],
    notify  => Service['smtpd'],
  }
  ->
  file { '/etc/smtpd/secrets' :
    owner  => root,
    group  => root,
    mode   => '0640',
    source => 'puppet:///modules/apps/smtpd.secrets',
  }
}

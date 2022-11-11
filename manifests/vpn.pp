
# Set the templates for the MongoDB VPN
class apps::vpn (

) inherits apps {

  # Templates
  case $facts['os']['family'] {

    'Gentoo' : {

      file { '/etc/ipsec.conf' :
        owner  => root,
        group  => root,
        mode   => '0644',
        source => 'puppet:///modules/apps/ipsec.conf',
      }

      file { '/etc/ipsec.secrets' :
        owner  => root,
        group  => root,
        mode   => '0600',
        source => 'puppet:///modules/apps/ipsec.secrets',
      }

      file { '/etc/ipsec.mongodb.secrets.template' :
        owner  => root,
        group  => root,
        mode   => '0644',
        source => 'puppet:///modules/apps/mongodb.secrets.template',
      }

      file { '/etc/ipsec.secrets.template' :
        ensure => absent,
      }
      
      file { '/etc/ipsec.mongodb.conf.template' :
        owner  => root,
        group  => root,
        mode   => '0644',
        source => 'puppet:///modules/apps/mongodb.conf.template',
      }

      file { '/etc/xl2tpd/xl2tpd.conf.template' :
        owner  => root,
        group  => root,
        mode   => '0644',
        source => 'puppet:///modules/apps/xl2tpd.conf.template',
      }

      file { '/etc/ppp/options.l2tpd.client.template' :
        owner  => root,
        group  => root,
        mode   => '0644',
        source => 'puppet:///modules/apps/options.l2tpd.client.template',
      }

      file { '/etc/tinyproxy/tinyproxy.conf.template' :
        owner  => root,
        group  => root,
        mode   => '0644',
        source => 'puppet:///modules/apps/tinyproxy.conf.template',
      }

    }

    'Debian' : {

      file { '/etc/ipsec.conf' :
        owner  => root,
        group  => root,
        mode   => '0644',
        source => 'puppet:///modules/apps/ipsec.conf',
      }

      file { '/etc/ipsec.secrets' :
        owner  => root,
        group  => root,
        mode   => '0600',
        source => 'puppet:///modules/apps/ipsec.secrets',
      }

      file { '/etc/ipsec.mongodb.secrets.template' :
        owner  => root,
        group  => root,
        mode   => '0644',
        source => 'puppet:///modules/apps/mongodb.secrets.template',
      }

      file { '/etc/ipsec.secrets.template' :
        ensure => absent,
      }
      
      file { '/etc/ipsec.mongodb.conf.template' :
        owner  => root,
        group  => root,
        mode   => '0644',
        source => 'puppet:///modules/apps/mongodb.conf.template',
      }

      file { '/etc/xl2tpd/xl2tpd.conf.template' :
        owner  => root,
        group  => root,
        mode   => '0644',
        source => 'puppet:///modules/apps/Debian/xl2tpd.conf.template',
      }

      file { '/etc/ppp/options.l2tpd.client.template' :
        owner  => root,
        group  => root,
        mode   => '0644',
        source => 'puppet:///modules/apps/options.l2tpd.client.template',
      }

      file { '/etc/tinyproxy/tinyproxy.conf.template' :
        owner  => root,
        group  => root,
        mode   => '0644',
        source => 'puppet:///modules/apps/tinyproxy.conf.template',
      }

      file { '/etc/NetworkManager/conf.d/70-oriol.conf' :
        owner  => root,
        group  => root,
        mode   => '0644',
        source => 'puppet:///modules/apps/70-oriol.conf',
      }

    }

  }

}


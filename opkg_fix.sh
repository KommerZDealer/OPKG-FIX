# /etc/init.d/opkg-fix (overlay)
#!/bin/sh /etc/rc.common
START=99

safe_opkg() {
    rm -f /var/lock/opkg.lock
    flock -n /var/lock/opkg.lock opkg "$@" || {
        echo "opkg failed: $@"
        return 1
    }
}

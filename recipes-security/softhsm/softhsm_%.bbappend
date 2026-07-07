FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"
SRC_URI += "file://0001-Prevent-accessing-of-global-c-objects-once-they-are-.patch"

# With GYROIDOS_PKCS11_SOFTHSM=y, scd uses softhsm's compiled-in default config
# /etc/softhsm2.conf on the read-only rootfs; only the token storage lives on
# the data partition.
# Target only: softhsm-native is used for build-time signing (p11-signing).
do_install:append:class-target() {
	if [ "y" = "${GYROIDOS_PKCS11_SOFTHSM}" ]; then
		sed -i 's|^[[:space:]]*directories\.tokendir.*|directories.tokendir = /data/cml/tokens/softhsm|' ${D}${sysconfdir}/softhsm2.conf
		grep -q '^directories\.tokendir = /data/cml/tokens/softhsm$' ${D}${sysconfdir}/softhsm2.conf || \
			bbfatal "tokendir not set in softhsm2.conf"
	fi
}

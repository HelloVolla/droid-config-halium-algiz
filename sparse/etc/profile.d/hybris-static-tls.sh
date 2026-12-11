# Same as the systemd DefaultEnvironment, for login shells
case "$GLIBC_TUNABLES" in
    *glibc.rtld.optional_static_tls=*) ;;
    *) export GLIBC_TUNABLES=glibc.rtld.optional_static_tls=4096 ;;
esac

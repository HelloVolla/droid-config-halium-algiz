#!/bin/sh
# Gate the clocks and power domains nothing has claimed, last, like the BSP
# does. The container loads these from vendor_dlkm at the end of insmod_sh,
# but only when its modules match the running kernel. Load ours once it is
# done; if the container already loaded them this does nothing.

while [ ! -e /dev/socket/property_service ]; do sleep 0.5; done
while [ "$(getprop init.svc.insmod_sh)" != stopped ]; do sleep 0.5; done

exec /sbin/modprobe -a clk-disable-unused mtk-pm-domain-disable-unused

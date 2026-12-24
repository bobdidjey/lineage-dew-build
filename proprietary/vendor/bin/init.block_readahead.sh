#!/vendor/bin/sh

str=$(grep MemTotal /proc/meminfo)
MemTotal=$(echo $str | cut -d " " -f 2)

dmpts=$(ls /sys/block/*/queue/read_ahead_kb | grep -e dm -e sd)

# Set 128 for <= 4GB &
# set 512 for >= 5GB targets.
if [ $MemTotal -le 4194304 ]; then
    ra_kb=128
else
    ra_kb=256
fi

for dm in $dmpts; do
    echo $ra_kb > $dm
done
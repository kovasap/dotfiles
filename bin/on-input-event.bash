#!/bin/bash

event="$1"
device_id="$2"
device_type="$3"
device_name="$4"

if [[ "$event" == "XIDeviceEnabled" && "$device_type" == "XISlavePointer" ]]; then
  /home/kovas/bin/fix-mice.bash
fi

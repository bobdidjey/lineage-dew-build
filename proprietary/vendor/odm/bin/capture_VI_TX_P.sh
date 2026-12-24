#LC ADD: Audio_Capture_VI_TX
#!/bin/sh

if [ -z $1 ];
then
  echo "ERROR: Duration NOT provided"
  echo "USAGE: $0 [duration_in_seconds]"
  exit 0
fi

# Capture 1 ENABLE
echo "Enabling VI_TX"
tinymix "UL1_CH1 ADDA_UL_CH1" 1
tinymix "UL1_CH2 ADDA_UL_CH2" 1
tinymix "ADC L Mux" "Left Preamplifier"
tinymix "ADC R Mux" "Right Preamplifier"
tinymix "PGA L Mux" "AIN0"
tinymix "PGA R Mux" "AIN0"

# pcm 4 = UL1
echo "Capturing VI_TX for $1 sec"
tinycap /sdcard/VI_TX_record.wav -D 0 -d 4 -c 2 -r 48000 -b 32 -T $1

# Capture 1 DISABLE
echo "Disabling VI_TX"
tinymix "ADC L Mux" "Idle"
tinymix "ADC R Mux" "Idle"
tinymix "PGA L Mux" "None"
tinymix "PGA R Mux" "None"
tinymix "UL1_CH1 ADDA_UL_CH1" 0
tinymix "UL1_CH2 ADDA_UL_CH2" 0

#END Audio_Capture_VI_TX

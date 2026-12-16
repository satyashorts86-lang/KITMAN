#!/bin/bash
# Устанавливаем APK, запускаем, жмём PLAY, ходим крестиком, ставим динамит, пауза — и снимаем скриншоты.
mkdir -p shots
adb install -r android/app/build/outputs/apk/release/app-release.apk
adb shell am start -n com.kitman.app/.MainActivity
sleep 12
adb exec-out screencap -p > shots/1_menu.png
W=$(adb shell wm size | grep -o '[0-9]*x[0-9]*' | tail -1); X=${W%x*}; Y=${W#*x}
adb shell input tap $((X/2)) $((Y*52/100)); sleep 4
adb exec-out screencap -p > shots/2_game.png
adb shell input swipe $((X*20/100)) $((Y*86/100)) $((X*20/100)) $((Y*76/100)) 1200; sleep 1
adb shell input tap $((X*82/100)) $((Y*90/100)); sleep 1
adb exec-out screencap -p > shots/3_bomb.png
adb shell input swipe $((X*20/100)) $((Y*86/100)) $((X*32/100)) $((Y*86/100)) 900; sleep 3
adb exec-out screencap -p > shots/4_boom.png
adb shell input keyevent 4; sleep 2
adb exec-out screencap -p > shots/5_pause.png
adb logcat -d -s KITMAN:I AndroidRuntime:E chromium:E > shots/log.txt || true

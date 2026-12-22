#!/bin/sh
# Rode depois de "npm run add:android": trava o app em paisagem e tela cheia.
F=android/app/src/main/AndroidManifest.xml
sed -i 's/<activity /<activity android:screenOrientation="sensorLandscape" /' "$F"
echo "Paisagem ativada em $F"

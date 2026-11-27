#!/bin/bash

AVD="Medium_Phone_API_37.0"

# Start emulator if it is not already running
if ! adb devices | grep -q "emulator-.*device$"; then
    echo "Starting Android emulator..."
    emulator -avd "$AVD" &
fi

# Wait until Android is ready
adb wait-for-device

until [ "$(adb shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = "1" ]; do
    sleep 2
done

# Build and install the app
./gradlew :cmp-android:installDemoDebug

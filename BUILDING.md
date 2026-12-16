# Building ATS Media Hub

Use Windows x64 with Visual Studio 2022, Desktop development with C++, and a Windows SDK with C++/WinRT. The SCS SDK headers are under src/sdk. Their license is in sdk_license.txt.

Close ATS before running tests. From an x64 Developer Command Prompt, run `Build.cmd test`. This creates bin\ats_media_hub.dll, loads it in a test host, exercises the controls and draws a sample card. The test host does not install the DLL.

Run `build\tests.exe --stress` to draw 30,000 frames with changing artwork and report private memory, graphics handles and paint times. This measures the overlay in isolation. Run `build\tests.exe --live` to check access to Windows media sessions.

For a manual test, start a song, launch ATS through Steam and check the overlay with the truck parked. Test next, previous, volume and camera cycling. Check that only the selected player changes. Close ATS and confirm the overlay disappears and the volume returns to the level you selected.

For Convoy, test both hosting and joining with a friend who has no plugin. Repeat with two installations and different tracks. Check each player’s volume and track independently.

## Input checks

Try next, previous, play/pause and volume with default and custom bindings. Verify that Esc cancels, Delete clears, duplicate mappings are rejected and settings survive a restart. Select a DirectInput wheel and bind an unused button. Check single presses, volume repeats and reconnects. Verify that the pedals and steering axis do not trigger radio commands. Start in the cab and tap D-pad Up eight times. Check the last view says Interior, then repeat with keyboard 9. Confirm a long press returns to the cab.

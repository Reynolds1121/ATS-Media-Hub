# ATS Media Hub

I made this because I got tired of having to Alt+Tab out of American Truck Simulator every time I wanted to control my movie, youtube video, skip a song or adjust volume (and I wanted an immersive in-game radio based on anything I'm listening to).

Start your music, movie, youtube video etc, launch ATS through Steam and drive. The radio opens and closes with the game. You only need one DLL. There’s no separate app or Media Hub Bridge to run.

![ATS Media Hub showing a song above the playback bar](Preview-compact.png)

## How to install

You’ll need the 64-bit Windows version of American Truck Simulator and a music player that supports Windows media controls. I’d start with the Spotify desktop app.

1. Close ATS.
2. On GitHub, open **Releases** and download **ATS-Media-Hub-v1.1.2-Windows-x64.zip**. Extract the ZIP.
3. In your Steam library, right-click **American Truck Simulator** and select **Manage → Browse local files**.
4. Open the **bin** folder, then **win_x64**. Open **plugins** or create it if it’s missing.
5. Copy **ats_media_hub.dll** into that folder. The path should look like this.

   ```text
   American Truck Simulator\bin\win_x64\plugins\ats_media_hub.dll
   ```

6. Start a song and open ATS. Accept the SCS SDK prompt if it appears. Load your truck and look above the Route Advisor.

The plugin loads directly through the [SCS Telemetry SDK](https://modding.scssoft.com/wiki/Documentation/Engine/SDK/Telemetry). It won’t show up in Mod Manager.

## Controls

I use an Xbox controller, but you can also use a keyboard or set up buttons on your steering wheel. The shortcuts work while ATS has focus.

| Action | Keyboard | Xbox controller |
|---|---|---|
| Next song | Ctrl + period | RB |
| Previous song | Ctrl + comma | LB + RB |
| Play or pause | Ctrl + slash | LB + A |
| Volume up | Ctrl + Shift + period | LB + RT |
| Volume down | Ctrl + Shift + comma | LB + LT |
| Pin or unpin the radio | F8 | Unassigned |
| Switch between interior and exterior sound | Shift + F8 | Unassigned |

Hold LB and tap A to play or pause. Holding A only toggles playback once. ATS still receives the button press, so check your Activate binding if both actions trigger.

Hold a volume shortcut to keep adjusting it. On a controller, hold LB before pressing the trigger.

**Try your bindings while parked.** ATS still sees those inputs. If you use LT and RT for braking and accelerating, they can still move your truck.

### Change a keyboard shortcut

1. Click the amber equalizer in the Windows system tray. You may need to click the arrow next to the clock.
2. Open **Keyboard** and pick an action.
3. Press the key you want. You can hold Ctrl, Shift or Alt with it.

Press **Esc** to cancel or **Delete** to clear a binding. If a shortcut is already in use by the radio, clear it first. **Keyboard → Restore defaults** puts the original shortcuts back.

### Set up a steering wheel

1. Connect your wheel and make sure Windows recognizes it.
2. Open the tray menu and go to **Steering wheel → Device**. Select your wheel.
3. Open **Steering wheel** again and choose an action.
4. Press the button you want to use. Repeat for each action.

I left the wheel buttons unassigned so you can pick ones you aren’t already using. The plugin reads up to 128 DirectInput buttons on one selected device. Pedals, steering axes and POV hats aren’t used for these bindings. Choose **Device → Off** to disable wheel input without losing your bindings. If you change wheels, check the button numbers or choose **Clear wheel buttons** and start over.

If your wheel is missing, press Win + R and enter `joy.cpl` to check whether Windows sees it. Reopen the tray menu to refresh the list. I’ve tested simulated button inputs and still need feedback from people using physical wheels.

## Playing Convoy with friends

If I skip a song, it skips on my PC. You keep listening to whatever you had playing on yours.

Your friends don’t need to install anything to hear their own music. If everyone installs the plugin, each person gets their own overlay, volume and controls. The plugin doesn’t broadcast audio or send song information to the Convoy.

I haven’t verified hosting and joining a live Convoy with this release yet. This covers ATS’s built-in Convoy mode. TruckersMP has its own rules.

## Make it yours

Open the radio’s tray menu to change these settings.

- **Music source** lets you pick a player. If you have Spotify and YouTube open, select Spotify and leave **Wait for preferred player** checked. That keeps the controls on Spotify even when you pause it.
- **Overlay** lets you choose from four positions and three sizes. **Overlay → Opacity** goes from 55% to 100%. I left it at 96% so the song stays readable in bright sunlight. Unpin the card if you only want it to pop up when the song changes or you use a shortcut. Long titles and artist names scroll.
- **Settings** lets you adjust the cabin effect, turn controller shortcuts off or pause your music when you shut the engine off.

The radio recognizes both the Next Camera and Interior Camera actions in Steam Input and the simple D-pad Up binding. It checks all four XInput slots for camera changes.

The music gets quieter outside the truck. Inside the cab, the stereo balance shifts as you turn your head. The radio follows the default camera buttons and counts eight views when you tap D-pad Up or press 9. ATS doesn’t tell the plugin which camera is active. If it gets out of sync, press **1** or hold **D-pad Up** to return to the cab. If you changed your camera bindings, turn off **Follow camera buttons** and use **Shift + F8**.

## If something isn’t working

- **No overlay?** Press F8 with ATS in focus. Try borderless windowed mode if you’re using exclusive fullscreen. Check that the DLL is directly inside the plugins folder.
- **Wrong song or player?** Pick the player under **Music source**. Some browsers group tabs together. Shared browser volume is off by default because it can change the volume of other tabs.
- **Skipping works but volume doesn’t?** Make sure your player uses the default Windows playback device. Some players only support certain controls.
- **Want a muffled exterior sound?** The default effect lowers volume. If you already use VB-Audio CABLE, route only your music app to CABLE Input, keep your speakers as the default output and enable **Virtual cable** under **Settings**. Switch the player back to your speakers before you exit ATS.

### Camera diagnostics

If the radio shows the wrong view, press **1** while driving, tap **D-pad Up** once, then open **Settings > Camera diagnostics** from the radio tray icon. The counts show which Steam Input, XInput and keyboard events the radio received since launch. Take a screenshot before closing ATS if you report a problem.

## Updates and removal

Close ATS before replacing the DLL. Keep **ats_media_hub.ini** if you want to keep your settings. To uninstall, delete the DLL and its INI file if present. Leave any other plugins alone.

## Privacy

The plugin reads playback information and artwork from Windows and uses local truck telemetry. It doesn’t record your music or upload your listening history. Your local INI can contain the preferred player, shortcuts and Windows device ID for the wheel you picked. If you report a bug, share your ATS version, player and what happened. Please keep your profile and settings files private.

## Disclaimer

ATS Media Hub is an independent, community-made plugin and is not affiliated with or endorsed by SCS Software or Valve.

This plugin uses the official SCS Telemetry SDK and is intended solely for controlling your local media player. It does not provide gameplay advantages.

Use this plugin at your own risk. I cannot guarantee compatibility with future game updates, third-party multiplayer services or other modifications.

I am not responsible for crashes, data loss, account restrictions or other issues resulting from its use. Always review the rules of any multiplayer service you use.

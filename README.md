# ATS Media Hub

I made this because I got tired of having to Alt+Tab out of American Truck Simulator every time I wanted to skip a song or turn my music down.

Start your music, launch ATS through Steam and drive. The radio opens and closes with the game. You only need one DLL. There’s no separate app or Media Hub Bridge to run.

![ATS Media Hub showing a song above the playback bar](Preview-compact.png)

## How to install

You’ll need the 64-bit Windows version of American Truck Simulator and a music player that supports Windows media controls. I’d start with the Spotify desktop app.

1. Close ATS.
2. On GitHub, open **Releases** and download **ATS-Media-Hub-v1.0.0-Windows-x64.zip**. Extract the ZIP.
3. In your Steam library, right-click **American Truck Simulator** and select **Manage → Browse local files**.
4. Open the **bin** folder, then **win_x64**. Open **plugins** or create it if it’s missing.
5. Copy **ats_media_hub.dll** into that folder. The path should look like this.

   ```text
   American Truck Simulator\bin\win_x64\plugins\ats_media_hub.dll
   ```

6. Start a song and open ATS. Accept the SCS SDK prompt if it appears. Load your truck and look above the Route Advisor.

The plugin loads directly through the [SCS Telemetry SDK](https://modding.scssoft.com/wiki/Documentation/Engine/SDK/Telemetry). It won’t show up in Mod Manager.

## Controls

I use an Xbox controller. These shortcuts work with XInput controllers while ATS has focus.

| What you want to do | What to press |
|---|---|
| Next song | RB |
| Previous song | Hold LB, then tap RB |
| Turn the music down | Hold LB, then press LT |
| Turn the music up | Hold LB, then press RT |
| Pin or unpin the radio | F8 |
| Switch between interior and exterior sound manually | Shift + F8 |
| Play or pause | Click the amber equalizer in the Windows system tray and select **Play / pause** |

Hold a trigger to keep adjusting the volume. If you’re already holding the trigger when you press LB, release the trigger and press it again.

**Try the controls while parked.** ATS still receives those button presses. If you use LT and RT for braking and accelerating, they can still move your truck. Check your bindings first.

## Playing Convoy with friends

If I skip a song, it skips on my PC. You keep listening to whatever you had playing on yours.

Your friends don’t need to install anything to hear their own music. If everyone installs the plugin, each person gets their own overlay, volume and controls. The plugin doesn’t broadcast audio or send song information to the Convoy.

I haven’t verified hosting and joining a live Convoy with this release yet. This covers ATS’s built-in Convoy mode. TruckersMP has its own rules.

## Make it yours

Click the **amber equalizer** in the Windows system tray. You may need to click the small arrow next to the clock.

- **Music source** lets you pick a player. If you have Spotify and YouTube open, select Spotify and leave **Wait for preferred player** checked. That keeps the controls on Spotify even when you pause it.
- **Overlay** lets you choose from four positions and three sizes. Unpin the card if you only want it to pop up when the song changes or you use a shortcut. Long titles and artist names scroll.
- **Settings** lets you adjust the cabin effect, turn controller shortcuts off or pause your music when you shut the engine off.

The music gets quieter outside the truck. Inside the cab, the stereo balance shifts as you turn your head. The plugin estimates the camera from the default controls. If it gets out of sync, press **1** or hold **D-pad Up** to return to the cab. If you changed your camera bindings, turn off **Follow camera buttons** and use **Shift + F8**.

## If something isn’t working

- **No overlay?** Press F8 with ATS in focus. Try borderless windowed mode if you’re using exclusive fullscreen. Check that the DLL is directly inside the plugins folder.
- **Wrong song or player?** Pick the player under **Music source**. Some browsers group tabs together. Shared browser volume is off by default because it can change the volume of other tabs.
- **Skipping works but volume doesn’t?** Make sure your player uses the default Windows playback device. Some players only support certain controls.
- **Want a muffled exterior sound?** The default effect lowers volume. If you already use VB-Audio CABLE, route only your music app to CABLE Input, keep your speakers as the default output and enable **Virtual cable** under **Settings**. Switch the player back to your speakers before you exit ATS.

## Updates and removal

Close ATS before replacing the DLL. Keep **ats_media_hub.ini** if you want to keep your settings. To uninstall, delete the DLL and its INI file if present. Leave any other plugins alone.

## Privacy

The plugin reads playback information and artwork from Windows and uses local truck telemetry. It doesn’t record your music or upload your listening history. Your settings can include your preferred player. If you report a bug, share your ATS version, player and what happened. Please keep your profile and settings files private.

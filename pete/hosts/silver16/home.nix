# Home-manager configuration specific to silver16
#
{ ... }:
{
  nixSpace = {
    hyprland = {
      nvidia = true;

      # Matched by description, not connector name. The 26.11 upgrade
      # renumbered the connectors (eDP-1 became eDP-2, DP-2 became DP-3),
      # which silently dropped both screens onto the catch-all rule below.
      # A description belongs to the panel itself, so a renumbering cannot
      # break it. Check the strings with `hyprctl monitors all`.
      monitors = [
        {
          output = "desc:BOE 0x0BC9";
          mode = "preferred";
          position = "3440x0";
          scale = 1;
        }
        {
          output = "desc:Dell Inc. DELL S3422DW 78DVZL3";
          mode = "preferred";
          position = "0x0";
          scale = 1;
        }
        # Catch-all for anything else plugged in, placed automatically.
        {
          output = "";
          mode = "preferred";
          position = "auto";
          scale = 1;
        }
      ];
    };

    # The Framework 16's panel backlight is driven by the NVIDIA WMI interface
    # rather than an amdgpu one, so both the waybar module and powerproud need
    # the device named.
    waybar.backlight = {
      enable = true;
      device = "nvidia_wmi_ec_backlight";
    };

    services.powerproud.backlightDevice = "nvidia_wmi_ec_backlight";

    programs.terminals.ghostty.bell = {
      enable = true;
      volume = 0.75;
    };

    programs.multiplexers.tmux.bellPopup = true;
  };
}

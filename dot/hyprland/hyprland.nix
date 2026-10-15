{ pkgs, ... }:

let
  hyprlandConfigSpecialWorkspaces = workspacesMap: 
    builtins.concatStringsSep "\n" ( map (workspace: ''
      submap = ${ workspace.workspace }Submap
      bind = ${ workspace.bind }, togglespecialworkspace, ${ workspace.workspace }Specworkspace
      bind = ${ workspace.bind }, submap, reset

      windowrule {
        name = force-app-special-${ workspace.workspace }
        ${ workspace.filter }

        workspace = special:${workspace.workspace}Specworkspace silent
      }

      submap = reset

      bind = ${ workspace.bind }, workspace, special:${ workspace.workspace }Specworkspace
      bind = ${ workspace.bind }, submap, ${ workspace.workspace }Submap

      exec-once = [workspace special:${ workspace.workspace }Specworkspace silent] ${ workspace.exec }
      windowrule {
        name = force-app-special-${ workspace.workspace }
        ${ workspace.filter }

        workspace = special:${workspace.workspace}Specworkspace silent
      }
    '') workspacesMap );
in {
  home.file = {
    ".config/hypr/images" = {
      source = ./images;
      recursive = true;
    };
  };

  imports = [
    ./hyprpaper.nix
    ./hyprshot.nix
    ./hyprlock.nix
    ./wayscriber.nix
  ];

  # Autostart after login, use root if something went wrong
  programs.zsh.loginExtra = ''
    if [ -z "$DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
      exec start-hyprland
    fi
  '';

  home.packages = with pkgs; [
    wl-clipboard
    playerctl
    brightnessctl
    cliphist
  ];

  wayland.windowManager.hyprland = let
    specialWorkspaceApps = [
      { workspace = "discord"; bind = "$mod, F"; exec = "vesktop"; filter = "match:class = vesktop"; }
      { workspace = "telegram"; bind = "$mod, T"; exec = "Telegram"; filter = "match:class = org.telegram.desktop"; }
    ];
  in {
    enable = true;
    configType = "hyprlang";
    settings = {
      "$mod" = "SUPER";

      bind = [
        "$mod, Q, exec, kitty"
        "$mod, W, exec, zen"
        "$mod, E, exec, thunar"
        "$mod, SPACE, exec, rofi -show drun"
        "$mod, A, exec, cliphist list | rofi -dmenu | cliphist decode | wl-copy"
        "$mod, L, exec, hyprlock"

        "$mod, S, exec, hyprshot --freeze -m region -o ~/Pictures/Screenshots"
        "$mod SHIFT, S, exec, hyprshot -m output -o ~/Pictures/Screenshots"
        ", PRINT, exec, hyprshot -m output --clipboard-only"
        "$mod, Z, exec, wayscriber --daemon-toggle"

        "$mod SHIFT, X, killactive"
        "$mod SHIFT, M, exit"

        "$mod, left, movefocus, l"
        "$mod, right, movefocus, r"
        "$mod, up, movefocus, u"
        "$mod, down, movefocus, d"

        "$mod, mouse_down, workspace, e+1"
        "$mod, mouse_up, workspace, e-1"
        "$mod, minus, workspace, e-1"
        "$mod, Equal, workspace, e+1"
        "$mod, 1, workspace, 1"
        "$mod, 2, workspace, 2"
        "$mod, 3, workspace, 3"
        "$mod, 4, workspace, 4"
        "$mod, 5, workspace, 5"
        "$mod, 6, workspace, 6"
        "$mod, 7, workspace, 7"
        "$mod, 8, workspace, 8"
        "$mod, 9, workspace, 9"
        "$mod, 0, workspace, 10"

        "$mod SHIFT, minus, movetoworkspace, e-1"
        "$mod SHIFT, Equal, movetoworkspace, e+1"
        "$mod SHIFT, 1, movetoworkspace, 1"
        "$mod SHIFT, 2, movetoworkspace, 2"
        "$mod SHIFT, 3, movetoworkspace, 3"
        "$mod SHIFT, 4, movetoworkspace, 4"
        "$mod SHIFT, 5, movetoworkspace, 5"
        "$mod SHIFT, 6, movetoworkspace, 6"
        "$mod SHIFT, 7, movetoworkspace, 7"
        "$mod SHIFT, 8, movetoworkspace, 8"
        "$mod SHIFT, 9, movetoworkspace, 9"
        "$mod SHIFT, 0, movetoworkspace, 10"

        "$mod, V, togglefloating"
        "$mod, P, pin"

        "SUPER, D, togglespecialworkspace, apps"

        ", XF86AudioPlay, exec, playerctl play-pause"
        ", XF86AudioNext, exec, playerctl next"
        ", XF86AudioPrev, exec, playerctl previous"
        ", XF86AudioMute, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
        ", XF86AudioMicMute, exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
      ];

      binde = [
        ", XF86AudioRaiseVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+ -l 1.5"
        ", XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
        ", XF86MonBrightnessUp, exec, brightnessctl set +5%"
        ", XF86MonBrightnessDown, exec, brightnessctl set 5%-"
      ];

      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];

      general = {
        border_size = 2;
        gaps_in = 10;
        gaps_workspaces = 20;
        "col.active_border" = "rgb(d79921)";
        "col.inactive_border" = "rgba(00000000)";

        layout = "dwindle";
      };

      workspace = [
        "s[true], gapsout:50, gapsin:15" # larger gaps for all special workspaces
      ];

      decoration = {
        rounding = 6;
        dim_inactive = false;

        blur = {
          enabled = true;
          size = 7;
          passes = 3;
          new_optimizations = true;
          noise = 0.05;
        };
      };

      animations = {
        enabled = true;

        bezier = [
        "easeSlide, 0, 1.02, 0.51, 0.93"
        ];

        animation = [
          "specialWorkspaceIn, 1, 5, easeSlide, slide bottom"
          "specialWorkspaceOut, 1, 4, easeSlide, slide top"
        ];
      };

      input = {
        kb_layout = "us,ua";
        kb_variant = "";
        kb_options = "grp:alt_shift_toggle";
        repeat_rate = 25;
        repeat_delay = 500;
        follow_mouse = 1;
        touchpad = {
          natural_scroll = true;
          drag_lock = true;
        };
      };

      misc = {
        disable_hyprland_logo = true;
        disable_splash_rendering = true;
        middle_click_paste = false;
      };

      ecosystem = {
        no_update_news = true;
        no_donation_nag = true;
      };

      exec-once = [
        "hyprctl setcursor Bibata-Modern-Classic 16"
        "wl-paste --type text --watch cliphist store"
        "wl-paste --type image --watch cliphist store"
        "ags run"
        "wayscriber -d"
      ];

      monitor = [
        ",highres,auto,1"
      ];

      plugin = {
        hyprbars = {
          bar_height = 25;
          bar_color = "rgb(d69826)";
          bar_title_enabled = true;
          "col.text" = "rgb(282828)";
        };
      };
    };
    extraConfig = hyprlandConfigSpecialWorkspaces specialWorkspaceApps;
    plugins = [
      # pkgs.hyprlandPlugins.hyprbars
    ];
  };
}

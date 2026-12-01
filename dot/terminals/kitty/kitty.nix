{ ... }:

{
  programs.kitty = {
    enable = true;
    themeFile = "gruvbox-dark";
    settings = {
      font_family = "JetBrainsMono Nerd Font";
      font_size = 11;
      background_opacity = 0.75;
      disable_ligatures = "never";
      scrollback_lines = 10000;
      enable_audio_bell = false;
      update_check_interval = 0;
      cursor_trail = 250;
      confirm_os_window_close = 0;
      window_padding_width = "15 10 15 10";
    };

    keybindings = {
      "ctrl+shift+t" = "no-op";
      "ctrl+shift+q" = "no-op";
      "ctrl+shift+right" = "no-op";
      "ctrl+shift+left" = "no-op";
      "ctrl+shift+." = "no-op";
      "ctrl+shift+," = "no-op";
      "f1" = "launch --cwd=current --type=os-window zsh";
      "f2" = "combine : launch --cwd=current --type=window zellij : nth_window -1 : close_window";
      "f3" = "launch --cwd=current --type=os-window nvim .";
      "f4" = "launch --cwd=current --type=background thunar";
    };
  };
}

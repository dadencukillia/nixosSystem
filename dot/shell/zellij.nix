{ ... }:

{
  programs.zellij = {
    enable = true;
    attachExistingSession = true;
    exitShellOnExit = true;
    settings = {
      theme = "catppuccin-mocha";
      pane_frames = false;
      show_startup_tips = false;
    };
  };
}

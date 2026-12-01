{ ... }:

{
  programs.zellij = {
    enable = true;
    attachExistingSession = true;
    exitShellOnExit = true;
    settings = {
      theme = "gruvbox-dark";
      pane_frames = false;
      show_startup_tips = false;
    };
  };
}

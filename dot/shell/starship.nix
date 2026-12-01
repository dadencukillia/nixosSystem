{ ... }:

{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      add_newline = true;
      format = ''[▏](fg:#d69826)[󰧞](bold fg:#fb4934)[󰧞](bold fg:#fe8019)[󰧞](bold fg:#b8bb26) $directory$git_branch
[▏](fg:#d69826)$username '';

      username = {
        format = "[$user\\$]($style)";
        show_always = true;
        style_user = "#b8bb26";
        style_root = "#b8bb26";
      };

      directory = {
        format = "[$path]($style)[$read_only]($read_only_style)";
        read_only = ":ro";
        style = "bold white";
        read_only_style = "bold white";
      };

      git_branch = {
        format = " [\\($branch(:$remote_branch)\\)]($style)";
        style = "white";
        disabled = false;
      };
    };
  };
}

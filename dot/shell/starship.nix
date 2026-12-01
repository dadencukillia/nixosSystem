{ ... }:

{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      add_newline = true;
      format = ''[▏](fg:#d69826)[󰧞](bold fg:#fb4934)[󰧞](bold fg:#fe8019)[󰧞](bold fg:#b8bb26) $directory
[▏](fg:#d69826)$username '';
      right_format = "$rust$cpp$bun$nodejs$golang$docker_context$git_branch";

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

      rust = {
        format = "[](#b7400f) ";
        disabled = false;
      };

      cpp = {
        format = "[](#0086d4) ";
        disabled = false;
      };

      bun = {
        format = "[](#fbf0df) ";
        disabled = false;
      };

      nodejs = {
        format = "[](#84ba64) ";
        disabled = false;
      };

      golang = {
        format = "[󰟓](#79d4fd) ";
        disabled = false;
      };

      docker_context = {
        format = "[󰡨](#1d63ed) ";
        disabled = false;
      };

      git_branch = {
        format = "[$symbol $branch(:$remote_branch)]($style)";
        symbol = "";
        style = "#fe8019";
        disabled = false;
      };
    };
  };
}

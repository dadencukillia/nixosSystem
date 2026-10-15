{ ... }:

{
  programs.zsh = {
    enable = true;
    localVariables = {
      PROMPT = "";
      RPROMPT = "";
    };
  };
}

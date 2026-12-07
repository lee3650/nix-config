_:
{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*".AddKeysToAgent = true;
  };

  services.ssh-agent.enable = true;
}

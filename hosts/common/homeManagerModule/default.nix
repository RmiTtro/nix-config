{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  pkgs-fix-filen,
  ...
}: {

  imports = [
    inputs.home-manager.nixosModules.home-manager
  ];
  
  home-manager = {
    extraSpecialArgs = { 
      inherit inputs outputs pkgs-fix-filen;
    };
    sharedModules = [ 
      outputs.homeManagerModules.addCopyOnChange 
    ];
  };
  
}
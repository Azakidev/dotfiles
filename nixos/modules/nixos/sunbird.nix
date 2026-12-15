{ inputs, config, pkgs, ... }:

{
    imports = [ inputs.phoenix.nixosModules.default ];

    programs.sunbird = {
        enable = true;
    };
}

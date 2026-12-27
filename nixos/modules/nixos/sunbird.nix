{ inputs, config, pkgs, ... }:

{
    imports = [ inputs.phoenix.nixosModules.default ];

    programs.sunbird = {
        enable = true;
        package = inputs.phoenix.packages.x86_64-linux.sunbird-mutable;
    };
}

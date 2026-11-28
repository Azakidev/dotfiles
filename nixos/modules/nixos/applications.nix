{ pkgs, ... }:

{
    users.users.zazag = {
        packages = with pkgs; [
            thunderbird
            resources
            localsend
            # obsidian # Literally a broken package
            # krita

            # Chat
            discord
            stoat-desktop
            beeper

            #Extra packages
            showtime
            gnome-tweaks
            papers
            gcolor3

            kdePackages.ark
            appimage-run
        ];
    };
}

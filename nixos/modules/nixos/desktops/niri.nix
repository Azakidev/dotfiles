{
    username,
    inputs,
    pkgs,
    ...
}:

{
    services = {
        gvfs.enable = true;
        udisks2.enable = true;
        upower.enable = true;
        accounts-daemon.enable = true;
        iio-niri.enable = true;

        gnome = {
            evolution-data-server.enable = true;
            glib-networking.enable = true;
            gnome-keyring.enable = true;
            gnome-online-accounts.enable = true;
        };
    };

    environment.systemPackages = with pkgs; [
        gnome-disk-utility
        gnome-characters
        gnome-calculator

        xwayland-satellite
        wl-clip-persist

        inputs.lupa.packages.${pkgs.stdenv.hostPlatform.system}.default
        inputs.vibepanel.packages.${pkgs.stdenv.hostPlatform.system}.default
        awww
        swayidle
    ];

    programs = {
        niri.enable = true;
        gtklock.enable = true;

        dux-shell = {
            enable = false;
            systemd.enable = false;
        };
    };
}

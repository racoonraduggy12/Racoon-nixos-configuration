# ________________________________________________________________________________________________________
# |                                                                                                      |
# | |\  | ‾‾|‾‾ \   /     /‾‾‾‾ /‾‾‾\ |\  | |‾‾‾‾ ‾‾|‾‾ /‾‾‾‾ |   | |‾‾‾\   /   ‾‾|‾‾ ‾‾|‾‾ /‾‾‾\ |\  |  |
# | | \ |   |    )os      |     |   | | \ | |———    |   | ___ |   | |———/  /_\    |     |   |   | |.nix  |
# | |  \| __|__ /   \     \____ \___/ |  \| |     __|__ \___] \___/ |   \ /   \   |   __|__ \___/ |  \|  |
# |                                                                                                      |
# ‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
{ config, pkgs, ... }:
# _____
# -dev-
# ‾‾‾‾‾
# TO DO:
# static wallpapers
# workspace 5
# implement fetch choice variable
# replace seppukuchi with a user name variable
# moving wallpapers
# theme generation / application
# install hyprland plugins (hyprglass)
# fix gnome-text-editor black screen WITHOUT making it only work on this machine
# test / fix kate privalage escalation issues
# fix neovim privalage excalation?
# describe ALL scripts and configs from Arch declaritively
# test more text editors
# test more terminals
# test gnome files (possible black screen)
# make ly work
# ssh?
# port recent keybind edits and scripts from Arch
# update arch .files repo
# create github repo
# configure firefox/other browswers declaritivly 
# look into configuring directly with home manager (likely a dead end, might require userwide installation of hyprland)



# ----------------------------------
# ---COMMON SYSTEM CONFIGURATIONS---
# ----------------------------------
# You will probably want to change some of these, especially on a laptop,
# so it is recommended to look through them.
# ALSO:
# check /etc/nixos/monitors and adjust per machine as needed.

let
	terminal = "kitty";
  	fileManager = "dolphin";
 	browser = "firefox";
	textEditor = "neovim";
  	menu = "fuzzel";
  	textEditorcmd = if (textEditor == "kate") || (textEditor == "gnome-text-editor") then textEditor else if (textEditor == "neovim") then "${terminal} sudo -E nvim" else "${terminal} sudo -E ${textEditor}";
  	menucmd = if (menu == "wofi") then "wofi --show drun" else if (menu == "rofi") then "rofi -show drun" else menu;
  	textEditorcls = if (textEditor == "kate") then ''org\.kde\.kate'' else if (textEditor == "gnome-text-editor") then ''org\.gnome\.TextEditor'' else textEditor;
  	fileManagercls = if (fileManager == "dolphin") then ''org\.kde\.dolphin'' else if (fileManager == "nautilus") then ''org\.gnome\.Nautilus'' else fileManager;
in
{

# Define your hostname. 
networking.hostName = "nixos";

# networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

# Enable networking.
networking.networkmanager.enable = true;

# Set your time zone.
time.timeZone = "America/Chicago";

# Select internationalisation properties.
i18n.defaultLocale = "en_US.UTF-8";

i18n.extraLocaleSettings = {
	LC_ADDRESS = "en_US.UTF-8";
  	LC_IDENTIFICATION = "en_US.UTF-8";
  	LC_MEASUREMENT = "en_US.UTF-8";
  	LC_MONETARY = "en_US.UTF-8";
  	LC_NAME = "en_US.UTF-8";
  	LC_NUMERIC = "en_US.UTF-8";
  	LC_PAPER = "en_US.UTF-8";
  	LC_TELEPHONE = "en_US.UTF-8";
  	LC_TIME = "en_US.UTF-8";
};

# Enable touchpad support (enabled default in most desktopManager).
# services.libinput.enable = true;

# Define a user account. Don't forget to set a password with ‘passwd’.
users.users."seppukuchi" = {
	isNormalUser = true;
  	description = "seppukuchi";
  	extraGroups = [ "networkmanager" "wheel" ];
  	packages = with pkgs; [
		#  Theoretically you would put user packages here
    		#  but this quickly gets confusing
    		#  so I would only mess with it if you have more then one user.
	];
};

services.xserver.videoDrivers = [
	"amdgpu"
  	"nvidia"
];

# Only for Nvidia GPUs.
hardware.nvidia = {
    	open = true;
    	modesetting.enable = true;
};

# Only for Nvidia GPUs when you have two GPUs.
hardware.nvidia.prime = {
    	offload = {
      		enable = true;
      		enableOffloadCmd = true;
    	};

	# Replace these with your gpu bus ids
    	amdgpuBusId = "PCI:6@0:0:0";
    	nvidiaBusId = "PCI:1@0:0:0";
};



# --------------------------------
# ---OTHER SYSTEM CONFIGURATION---
# --------------------------------
# You will likely not need to change any of them and many will break things if you do.
# Here they are anyways.

# Some programs need SUID wrappers, can be configured further or are
# started in user sessions.
# programs.mtr.enable = true;
# programs.gnupg.agent = {
#   enable = true;
#   enableSSHSupport = true;
# };

# List services that you want to enable:

# Enable the OpenSSH daemon.
# services.openssh.enable = true;

system.nixos.distroName = "Nyarch Linux";
system.nixos.distroId = "nyarchlinux";
system.nixos.variantName = "x86_64";
system.nixos.variant_id = "x86_64";

# Open ports in the firewall.
# networking.firewall.allowedTCPPorts = [ ... ];
# networking.firewall.allowedUDPPorts = [ ... ];
# Or disable the firewall altogether.
# networking.firewall.enable = false;

# Copy the NixOS configuration file and link it from the resulting system
# (/run/current-system/configuration.nix). This is useful in case you
# accidentally delete configuration.nix.
# system.copySystemConfiguration = true;

# This value being lower than the current NixOS release does NOT mean your system is
# out of date, out of support, or vulnerable.
#
# Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
# and migrated your data accordingly.
#
# For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
system.stateVersion = "26.05"; # Did you read the comment?


# Configure network proxy if necessary
# networking.proxy.default = "http://user:password@proxy:port/";
# networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

# Enable the GNOME Desktop Environment.
services.displayManager.gdm.enable = true;
services.desktopManager.gnome.enable = true;

# Configure keymap in X11
services.xserver.xkb = {
	layout = "us";
    	variant = "";
};

# Enable CUPS to print documents.
services.printing.enable = true;
security.polkit.enable = true;
# Enable sound with pipewire.
services.pulseaudio.enable = false;
security.rtkit.enable = true;
services.pipewire = {
	enable = true;
	alsa.enable = true;
	alsa.support32Bit = true;
	pulse.enable = true;
	# If you want to use JACK applications, uncomment this
	# jack.enable = true;
};

imports =
[ # Include the results of the hardware scan.
	./hardware-configuration.nix
	./monitors.nix
	./packages.nix
];

# Use the systemd-boot EFI boot loader.
boot.loader.systemd-boot.enable = true;
boot.loader.efi.canTouchEfiVariables = true;

# Use latest kernel.
boot.kernelPackages = pkgs.linuxPackages_latest;
# Allow unfree packages
nixpkgs.config.allowUnfree = true;

# Enable flakes
nix.settings.experimental-features = [ "nix-command" "flakes" ];

# Enable graphics, like at all
hardware.graphics = {
	enable = true;
	enable32Bit = true;
};



# --------------------------
# ---PACKAGE INSTALLATION---
# --------------------------
# These are for all machines using you config,
# if you want to install something on one machine and not another you should use
# /etc/nixos/packages.nix

# Install firefox.
programs.firefox.enable = true;

# Install steam
programs.steam = {
	enable = true;
	remotePlay.openFirewall = true;
	dedicatedServer.openFirewall = true;
};
  
programs.hyprland = {
	enable = true;
	xwayland.enable = true;
};

# List packages installed in system profile.
# You can use https://search.nixos.org/ to find more packages (and options).
environment.systemPackages = with pkgs; [
	btop
	(pkgs.${menu})
	vim
	kitty
	fastfetch
	grim
	slurp
	wine
	webcord
	mpv
	awww
	hyprpolkitagent
	qt6Packages.fcitx5-configtool
	(if (fileManager == "dolphin") then pkgs.kdePackages."dolphin" else pkgs.${fileManager})
#	wofi
	gimp
	rofimoji
	xdg-desktop-portal-hyprland
	kdePackages.kio-admin
	python3
	quickshell
	mpvpaper
	(qt6Packages.fcitx5-with-addons.override {
    		addons = with pkgs; [
     			fcitx5-mozc
      			fcitx5-gtk
    		];
  	})
] ++ (
	if (textEditor == "kate")
	then [
		pkgs.kdePackages."kate" 
		pkgs.kdePackages."ktexteditor"
	]
	else [
		pkgs.${textEditor}
	]
);



# ------------------------
# ---/home CONFIG FILES---
# ------------------------
home-manager.users.seppukuchi = { pkgs, ... }: {
	home.stateVersion = "26.05";

# kitty.conf - kitty configuration
	xdg.configFile."kitty/kitty.conf".text = ''
background_opacity 0.5

confirm_os_window_close 0
font_family      family="Terminess Nerd Font Mono"
bold_font        auto
italic_font      auto
bold_italic_font auto

allow_remote_control yes
foreground #AF2438

color0  #C1381D
color1  #BC3323
color2  #B82E2A
color3  #B32931
color4  #AF2438
color5  #921F48
color6  #70234E
color7  #64234C
color8  #59244B
color9  #4E254A
color10 #442445
color11 #3A2340
color12 #30223B
color13 #241F31
color14 #241F31
color15 #000000

remember_window_size no
initial_window_width 1280
initial_window_height 800
window_border_radius 16
hide_window_decorations yes
	'';

# hyprland.lua - main hyprland configuration
	xdg.configFile."hypr/hyprland.lua".text = ''
require("./conf/monitors")
require("./conf/keybindings")
require("./conf/myprograms")
require("./conf/lookandfeel")
require("./conf/colors")
require("./conf/workspaces")
require("./conf/hyprglass")
require("./conf/windowrules")
-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/
hl.on("hyprland.start", function ()
   hl.exec_cmd("awww-daemon")
   hl.exec_cmd("systemctl --user start hyprpolkitagent")
   hl.exec_cmd("fcitx5 -d --replace")
   hl.exec_cmd("sleep 0.5 && source ~/.config/hypr/background-setter.sh")
   hl.exec_cmd("sleep 1 && quickshell -p ~/.config/hypr/bkclockslop.qml")
   hl.exec_cmd("sleep 1 && ~/.config/hypr/kitty.sh")
end)
-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")


-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/configuring/core/advanced-configuration/permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

-- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/ for more


----------------
----  MISC  ----
----------------

hl.config({
    misc = {
	force_default_wallpaper = -1,    -- Set to 0 or 1 to disable the anime mascot wallpapers
	disable_hyprland_logo   = true, -- If true disables the random hyprland logo / anime girl background. :(
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
	kb_layout  = "us",
	kb_variant = "",
	kb_model   = "",
	kb_options = "",
	kb_rules   = "",

	follow_mouse = 1,

	sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

	touchpad = {
	    natural_scroll = false,
	},
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- Example per-device config
-- See https://wiki.hypr.land/configuring/core/devices/ for more
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})

	'';

# colors.lua - hyprland border colors
	xdg.configFile."hypr/conf/colors.lua".text = ''
hl.config({
general = {
	col = {
	    active_border   = { colors = {"rgba(af2438ee)", "rgba(59244bee)"}, angle = 45 },
	    inactive_border = "rgba(241f31aa)",
	}
}
})
	'';

# hyprglass.lua - hyprland liquid glass plugin configuration
	xdg.configFile."hypr/conf/hyprglass.lua".text = ''
if hl.plugin.hyprglass then
    local hg = hl.plugin.hyprglass

    hg.config({
	default_theme = "dark",
	default_preset = "glassy",
	tint_color = 0x77777711,
	bevel_size = 8,
	bevel_strength = 0.0,
	bevel_shadow = 0.65,
	brightness = 0.9,
	dark = { brightness = 0.82 },
	light = { adaptive_boost = 0.5 },

	layers = { enabled = true },
    })

    -- Layer surfaces: each call whitelists the namespace and configures it
    hg.layer("waybar", { preset = "subtle", mask_threshold = 0.05 })
    hg.layer("swaync")
    hg.layer("quickshell:bezel", { preset = "ui", mask_threshold = 0.3 })
    hg.layer("debug-panel", { exclude = true })

    -- Presets
    hg.preset("clear", {
	glass_opacity = 1.0,
	blur_strength = 1.5,
	dark = { brightness = 0.7 },
	light = { brightness = 1.2 },
    })

    hg.preset("glassy", {
	inherits = "glass",
	glass_opacity = 1.0,
--        glass_opacity = 0.8,
--        blur_strength = 2.0,
	blur_strength = 0.0,
	dark = { brightness = 0.7 },
	light = { brightness = 1.2 },
	refraction_flow = 0.0,
	refraction_spread = 1.0,
    })

    hg.preset("contrasted", {
	inherits = "high_contrast",
	contrast = 1.25,
	adaptive_dim = 0,
	dark = { tint_color = 0x8899aa22 },
    })
    end
	    '';

# keybindings.lua - hyprland keybinds
	    xdg.configFile."hypr/conf/keybindings.lua".text = ''
---------------------
---- KEYBINDINGS ----
---------------------

-- Loads preferred programs
local terminal    = "${terminal}"
local fileManager = "${fileManager}"
local menu        = "${menucmd}"

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/configuring/core/binds/ for more
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("${terminal}"))
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("~/.config/hypr/staticwp.sh"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("~/.config/hypr/movingwp.sh"))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("${fileManager}"))
hl.bind(mainMod .. " + K", hl.dsp.exec_cmd("${textEditorcmd}"))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.exec_cmd("~/.config/hypr/kitty.sh"))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("${menucmd}"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Move windows with mainMod + control + arrow keys
hl.bind(mainMod .. " + CTRL + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + down",  hl.dsp.window.move({ direction = "down" }))

-- Resize windows with mainMod + alt + arrow keys
hl.bind(mainMod .. " + ALT + left",  hl.dsp.window.resize({ x = -100, y = 0, relative = true}), { repeating = true })
hl.bind(mainMod .. " + ALT + right", hl.dsp.window.resize({ x = 100, y = 0, relative = true}), { repeating = true })
hl.bind(mainMod .. " + ALT + up",    hl.dsp.window.resize({ x = 0, y = -100, relative = true}), { repeating = true })
hl.bind(mainMod .. " + ALT + down",  hl.dsp.window.resize({ x = 0, y = 100, relative = true}), { repeating = true })

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
-- Workspace 5 opens several windows, switching to any other workspace closes them
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
    if( i ~= 5 ) then
        hl.bind(mainMod .. " + " .. key,             hl.dsp.exec_cmd("~/.config/hypr/ws5leave.sh"))
        hl.bind(mainMod .. " + SHIFT + " .. key,             hl.dsp.exec_cmd("~/.config/hypr/ws5leave.sh"))
    else
        hl.bind(mainMod .. " + " .. 5,             hl.dsp.exec_cmd("~/.config/hypr/ws5create.sh"))
    end
end

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ direction = "down" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- Custom keybinds
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("~/.local/bin/time-overlay.py"))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("~/.config/hypr/screenshot.sh"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("~/.config/hypr/bkwrapper.sh"))
hl.bind(mainMod .. " + PERIOD", hl.dsp.exec_cmd("rofimoji --selector ${menu} --action type"))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("${browser}"))

-- Toggle fullscreen with mainMod + shift + f
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ action = "toggle" }))
	'';

# lookandfeel.lua - defines varies visual stylings for hyprland, namely shadows, animations, rounded corners, blur, and borders
	xdg.configFile."hypr/conf/lookandfeel.lua".text = ''
-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 20,

        border_size = 2,

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
            size      = 3,
            passes    = 1,
            vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

-- Curves and animations, see https://wiki.hypr.land/configuring/core/animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })
	'';

# myprograms.lua - completely useless iirc
	xdg.configFile."hypr/conf/myprograms.lua".text = ''
---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "${terminal}"
local fileManager = "${fileManager}"
local menu        = "${menu}"
	'';

# windowrules.lua - hyprland window-rule configuration
	xdg.configFile."hypr/conf/windowrules.lua".text = ''
--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name = "transparancy",
    match = {
        class = "^.*$"
    },
    opacity = "0.5 0.5 1.0",
})

hl.window_rule({
        name = "opacity",
        match = {
            class = [[^(${browser})|(${textEditorcls})|(${fileManagercls})|(${terminal})|(scriptkitty_?l?a?s?t?)|(steam_app_3655376814)|(gimp)|(Tor Browser)|(com\.interversehq\.qView)|(galculator)|(org\.gnome\.baobab)$]]
        },
        opacity = "1.0 1.0 1.0",
})

hl.window_rule({
    name = "nonfloat",
    match = {
        class = [[^(blender)|(xdg-desktop-portal-gtk)$]]
    },
    opacity = "1.0 1.0 1.0",
    float = false,
})

hl.window_rule({
    name = "float",
    match = {
        class = [[^(nekokun)$]]
    },
    opacity = "1.0 1.0 1.0",
    float = true,
    size = { 600, 600 },
    move = { 2, 2 },
    no_blur = true,
})

hl.window_rule({
    name = "steamonscreen",
    match = {
        title = [[^(Steam Input On-screen Keyboard)$]]
    },
    opacity = "0.5 0.5 1.0",
    move = {320, 720}
})
	'';

# workspaces.lua - hyprland workspace-rules configuration
	xdg.configFile."hypr/conf/workspaces.lua".text = ''
    -- Ref https://wiki.hypr.land/configuring/core/rules/workspace-rules/

local state = {
    ratio = 0.58,
    offset = 0,
}

local sides = { "left", "top", "right", "bottom" }
local opposite = {
    left = "right",
    right = "left",
    top = "bottom",
    bottom = "top",
}

local function clamp(x, min, max)
return math.max(min, math.min(max, x))
end

hl.layout.register("spiral", {
    recalculate = function(ctx)
    local n = #ctx.targets
    if n == 0 then
        return
        end

        local area = ctx.area

        for i, target in ipairs(ctx.targets) do
            if i == n then
                target:place(area)
                else
                    local side = sides[((i - 1 + state.offset) % #sides) + 1]
                    target:place(ctx:split(area, side, state.ratio))
                    area = ctx:split(area, opposite[side], 1.0 - state.ratio)
                    end
                    end
                    end,

                    layout_msg = function(ctx, msg)
                    local command, arg = msg:match("^(%S+)%s*(.*)$")

                    if command == "ratio" then
                        state.ratio = clamp(tonumber(arg) or state.ratio, 0.1, 0.9)
                        elseif command == "grow" then
                            state.ratio = clamp(state.ratio + 0.05, 0.1, 0.9)
                            elseif command == "shrink" then
                                state.ratio = clamp(state.ratio - 0.05, 0.1, 0.9)
                                elseif command == "rotate" then
                                    state.offset = (state.offset + 1) % #sides
                                    else
                                        return "spiral: expected ratio <0.1..0.9>, grow, shrink, or rotate"
                                        end

                                        return true
                                        end,
})

hl.workspace_rule({
    workspace = "1",
    layout = "dwindle",
    monitor = "HDMI-A-1",
    default = true,
    persistent = true
})

hl.workspace_rule({
    workspace = "2",
    layout = "scrolling",
    monitor = "DP-1",
    default = true,
    persistent = true
})

hl.workspace_rule({
    workspace = "3",
    layout = "scrolling",
    monitor = "DP-2",
    default = true,
    persistent = true
})


hl.workspace_rule({
    workspace = "4",
    layout = "dwindle",
    monitor = "DP-4",
    default = true,
    persistent = false
})


hl.workspace_rule({
    workspace = "5",
    layout = "dwindle",
    monitor = "HDMI-A-1",
    default = false,
    persistent = false
})

hl.workspace_rule({
    workspace = "6",
    layout = "scrolling",
    monitor = "HDMI-A-1",
    default = false,
    persistent = false,
    layout_opts = {
        direction = "right",
    }
})

hl.workspace_rule({
    workspace = "7",
    layout = "lua:spiral",
    monitor = "HDMI-A-1",
    default = false,
    persistent = false
})

hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- See https://wiki.hypr.land/configuring/layouts/master-layout/ for more
hl.config({
    master = {
        new_status = "inherit",
        new_on_top = true,
        mfact = 0.618,
        orientation = "left"
    },
})

-- See https://wiki.hypr.land/configuring/layouts/scrolling-layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
        direction = "up",
        column_width = 1.0,
    },
})
	'';

# init.lua - configuration for Neovim, changes are line numbers by default, yank to system clipboard by default and useless privalage escalation stuff that doesnt work.
	xdg.configFile."nvim/init.lua".text = ''
	vim.api.nvim_create_user_command("Ssave", function()
	    vim.cmd("write !pkexec --disable-internal-agent tee %"
	    	.. vim.fn.shellescape(file) .. " > /dev/nul")
	    vim.cmd("edit!")
	end, {})

	vim.opt.number = true
	vim.opt.clipboard = "unnamedplus"
	'';

# bkclockslop.qml - background clock written in quickshell because I couldnt get python working.
	xdg.configFile."hypr/bkclockslop.qml" = {
		text = ''
import QtQuick
import Quickshell
import Quickshell.Wayland

PanelWindow {
    id: clock

    anchors {
        bottom: true
        left: true
    }

    margins {
        bottom: 40
        left: 40
    }

    implicitWidth: clockColumn.implicitWidth
    implicitHeight: clockColumn.implicitHeight

    color: "transparent"

    WlrLayershell.layer: WlrLayer.Background
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

    Column {
        id: clockColumn

        spacing: 0

        Text {
            text: Qt.formatDate(
                new Date(),
                "dddd, MMMM "
            ) + ordinal(new Date().getDate())

            color: "#AF2438"
            font.family: "OPTIBankGothic"
            font.pixelSize: 56
        }

        Text {
            id: timeText

            text: Qt.formatTime(new Date(), "HH:mm:ss")

            color: "#AF2438"
            font.family: "OPTIBankGothic"
            font.pixelSize: 156
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true

        onTriggered: {
            timeText.text = Qt.formatTime(
                new Date(),
                "HH:mm:ss"
            )

            clockColumn.children[0].text =
                Qt.formatDate(new Date(), "dddd, MMMM ")
                + ordinal(new Date().getDate())
        }
    }

    function ordinal(n) {
        if (n % 100 >= 11 && n % 100 <= 13)
            return n + "th"

        switch (n % 10) {
            case 1: return n + "st"
            case 2: return n + "nd"
            case 3: return n + "rd"
            default: return n + "th"
        }
    }
}
		'';
		executable = true;
	};

# kitty.sh - A script that summons kittyglock
	xdg.configFile."hypr/kitty.sh" = {
		text = ''
kitty -o background_opacity=0.0 --class nekokun sh -c 'cat ~/.config/hypr/kittyglock.txt & exec sleep infinity'

# rannum=$((1 + $RANDOM % 20))
# if [ $rannum == 1 ]; then
#     kitty -o background_opacity=0.0 --class nekokun sh -c 'haru --pat & exec sleep infinity'
# elif [ $rannum == 2 ]; then
#     kitty -o background_opacity=0.0 --class nekokun sh -c 'haru --feed & exec sleep infinity'
# else
#     kitty -o background_opacity=0.0 --class nekokun sh -c 'haru & exec sleep infinity'
# fi
		'';
		executable = true;
	};

# kittyglock.txt - nya~ bang bang
	xdg.configFile."hypr/kittyglock.txt".text = ''
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣤⣤⣤⡀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣶⣿⠟⠉⠉⠻⣿⡄
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⣾⠿⠉⠀⠀⠀⠀⠀⠹⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣴⣾
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⣿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣴⣾⡿⠛⠉
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⣿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⣾⡿⠟⠁
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣴⣿⡿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣷⣶⣶⣦⣤⣤⣄⡀⠀⢀⣠⣾⣿⠿⠋⠀⠀⠀⠀⠀⣠
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣤⠶⠞⣿⠟⠋⠉⠉⠙⣻⠿⢿⣿⣿⣿⠟⠁⠀⠀⠀⠀⠀⢀⡼⠁
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⠁⠛⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⠟⠁⢠⡞⠁⠀⠀⠀⢀⡴⠋⠀⢀⡿⠋⠁⠀⠀⠀⠀⠀⠀⠀⡞⠁
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣼⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⠃⠀⢠⠏⠀⠀⠀⠀⣰⠏⠀⠀⣠⠟⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡥⠤⡀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⣇⠀⣠⡏⠀⠀⠀⠀⣼⠁⠀⠀⣰⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡴⠁
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣄⣄⣼⣿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢻⡶⠋⠀⠀⠀⠀⢸⣧⠀⠀⣴⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢧
⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣀⠀⠀⠀⠀⣾⡿⠿⣿⡿⠁⠀⠀⠀⠀⠀⠀⣠⣶⣶⣶⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠛⠛⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠳
⠀⠀⠀⠀⠀⠀⢀⣾⠿⠛⢿⣿⣷⣄⡀⣿⠃⠀⠈⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⣿⣿⣧
⠀⠀⠀⣠⣤⣦⣼⣿⠀⠀⠀⣿⣿⣿⣿⣿⣦⣀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⡿⠀⠀⠀⢀⣀⣀⣀⣀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣤⣾⣿⣿⣿⣷⣄
⠀⣠⣾⡿⠋⠉⠉⠁⠀⠀⠀⠀⠉⢯⡙⠻⣿⣿⣷⣤⡀⠀⠀⠀⠀⢿⣿⣿⣿⣿⡿⠃⢀⡤⠖⠋⠉⠉⠉⠉⠉⠉⠒⠦⣄⠀⠀⠀⠀⠀⣾⣿⣿⣿⣿⣿⣿⣿⣧
⣾⣿⠋⠀⠀⠀⠀⣀⣀⠀⠀⠀⠀⠀⠙⢦⣄⠉⠻⢿⣿⣷⣦⡀⠀⠈⠙⠛⠛⠋⠀⢰⠟⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠳⣄⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⡇⠀⠀⠀⣴⠟⣫⣿⣿⣄⠀⠀⠀⠀⡶⢌⡙⠶⣤⡈⠛⠿⣿⣷⣦⣀⠀⠀⠀⠀⡇⠀⢻⣄⠀⠀⣠⢷⠀⠀⠀⠀⠀⡶⠀⠘⡆⠀⠀⠻⣿⣿⣿⣿⣿⣿⣿⡟
⣿⡇⠀⠀⢸⣟⢸⣿⣿⣿⣿⠀⠀⠀⠀⡇⠀⠈⠛⠦⣝⡳⢤⣈⠛⠻⣿⣷⣦⣀⠀⠀⠀⠀⠈⠙⠋⠁⠀⠛⠦⠤⠤⠚⠁⠀⠀⢳⠀⠀⠀⠈⠛⠿⠿⠿⠟⠋
⣿⡇⠀⠀⠈⢿⣞⣿⣿⣿⠏⠀⠀⠀⠀⡇⠀⠀⠀⠀⠀⠙⠳⢬⣛⠦⠀⠙⢻⣿⣷⣦⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡞
⣿⡇⠀⠀⠀⠀⠉⠛⠋⠁⠀⠀⠀⠀⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⠈⠁⠀⠀⠈⣿⠉⢻⣿⣷⣦⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡼⠁
⣿⡇⠀⠀⠀⠀⠀⣠⣄⠀⠀⢰⠶⠒⠒⢧⣄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠀⢸⡇⢸⡟⢿⣷⣦⣴⣶⣶⣶⣶⣤⣔⠋
⣿⡇⠀⠀⣤⠀⠀⠿⠿⠁⢀⡿⠀⠀⠀⡄⠈⠙⡷⢦⣄⡀⠀⠀⠀⠀⠀⠀⠀⣿⠀⢸⡇⢸⡇⠀⣿⠙⣿⣿⣉⠉⠙⠿⣿⣧
⣿⡇⠀⠀⠙⠷⢤⣀⣠⠴⠛⠁⠀⠀⠀⠇⠀⠀⡇⢸⡏⢹⡷⢦⣄⡀⠀⠀⠀⣿⡀⢸⡇⢸⡇⠀⡟⠀⢸⠀⢹⡷⢦⣄⣘⣿⡆
⣿⣿⠢⣤⡀⠀⠀⠀⠀⠀⠀⣠⠾⣿⣿⡷⣤⣀⡇⠸⡇⢸⡇⢸⠉⠙⠳⢦⣄⡻⢿⣾⣧⣸⣧⠀⡇⠀⢸⠀⢸⡇⢤⣈⠙⠻⣿⣆
⢹⣿⣷⣌⡉⠛⠲⢶⣶⠖⠛⠛⢶⣄⡉⠛⠿⣽⣿⣶⣧⣸⡇⢸⠀⠀⠀⠀⠈⠙⠲⢮⣝⠻⣿⣷⣷⣄⣸⠀⢸⡇⠀⠈⠁⠀⢸⣿
⠀⠈⠙⠻⢿⣷⣶⣤⣉⡻⢶⣄⣀⠈⠙⠳⢦⣈⡉⠻⢿⣿⣷⣾⣦⡀⠀⠀⠀⠀⠀⠀⠈⠙⠲⢭⣛⠿⣿⣷⣼⡇⠀⠀⠀⠀⠈⣿⡇⠀⠀⠀⠀⠀⠀⣀⠀⠀⠀⠀⠀⠀⠀⠀⣀
⠀⠀⠀⠀⠀⠈⠙⠻⢿⣿⣷⣶⣽⣻⡦⠀⠀⠈⠙⠷⣦⣌⡙⠻⢿⣟⣷⣤⣀⠀⠀⠀⠀⠀⠀⠀⠈⠙⠳⢯⣻⡇⠀⠀⠀⠀⠀⢸⣿⠀⣀⠀⠀⠀⠀⠈⠳⣄⠀⠀⠀⢀⡏⠙⠛
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⠻⢿⣿⣿⣿⣶⣤⣤⣤⣀⣈⠛⠷⣤⣈⡛⠷⢽⡻⢶⣄⣀⠀⠀⠀⠀⠀⠀⠀⠈⠛⠳⢤⣀⠀⠀⢸⣿⡀⠈⠳⢤⣀⣀⣰⠃⠈⠛⠶⠶⠿⠃⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢈⣿⡿⠛⠉⠙⠛⠛⠻⢷⣦⣄⣩⣿⠶⠖⠛⠛⠛⠛⠛⠛⠿⢷⣶⣦⣄⠀⠀⠀⠀⠉⢻⣶⣿⣿⠇⠀⠀⠀⠉⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⠁⠀⠀⠀⠀⠀⠀⠀⣿⣿⠋⠀⠀⠀⠀⠀⣠⠖⠂⠀⠀⠀⠈⠙⠿⣿⣦⡄⠀⠀⣸⣿⠟⠋
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇⠀⠀⠀⠀⣰⠊⠁⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⢿⣶⣄⣿⡇
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⠇⠀⠀⠀⠀⠀⠀⠀⠀⢸⣧⠀⠀⢀⠞⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡠⠙⢿⣿⣇⡀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡿⠿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⡿⠦⠠⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠧⠤⠄⠙⡿⠿⠦⠤⠤⠤⠤⠄
	'';

# screenshot.sh - a screenshot script
	xdg.configFile."hypr/screenshot.sh" = {
		text = ''
datedata="$(date +%y-%j-%H-%M-%S)"
file=~/Pictures/Screenshots/$datedata.png
echo $file
grim -g "$(slurp)" $file
		'';
		executable = true;
	};
  };
  
}

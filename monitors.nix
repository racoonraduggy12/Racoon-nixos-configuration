{ config, pkgs, ... }:
{
environment.systemPackages = with pkgs; [
	# put packages you dont want to be installed across all your machines here.
];
}

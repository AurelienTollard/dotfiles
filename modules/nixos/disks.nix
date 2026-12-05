# Disk management GUI (GNOME Disks). Works through udisks2 + polkit, so it
# runs as the user and only asks for privileges per action.
{
  programs.gnome-disks.enable = true;
}

# Keys allowed to log in as the remote build account (nixSpace.nix.buildHost)
# on every build host. Kept in one place so a new client key reaches all
# builders at once, instead of one builder quietly refusing it.
[
  # Primary YubiKey
  "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIJFGmlG/CcvESUuFCGx66DyW9GUqWoMR+Almk1i+E98CAAAACHNzaDpwZXRl pete-primary@p22.lan"
  # Backup YubiKey
  "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAICjaf/0nEezgVctqf3IkMC3T6oeS6RP3ap1owC939VgWAAAACHNzaDpwZXRl pete-backup@p22.lan"
  # Nix daemon builder key
  "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKDa64nzci/B0UqrvqJxmzVJgI3c7f8LD48x3UBwD8jQ remotebuild@p22.lan"
]

# Keys allowed to log in as the remote build account (nixSpace.nix.buildHost)
# on every build host. Kept in one place so a new client key reaches all
# builders at once, instead of one builder quietly refusing it.
[
  # Primary YubiKey
  "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIJFGmlG/CcvESUuFCGx66DyW9GUqWoMR+Almk1i+E98CAAAACHNzaDpwZXRl pete-primary@p22.lan"
  # Backup YubiKey
  "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAICjaf/0nEezgVctqf3IkMC3T6oeS6RP3ap1owC939VgWAAAACHNzaDpwZXRl pete-backup@p22.lan"
  # Nix daemon builder keys, one per client, so one machine can be cut off
  # without touching the others. The private halves are agenix secrets in
  # nix-space/hosts/<host>/secrets/p22-build-key.age.
  #
  # silver16
  "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKDa64nzci/B0UqrvqJxmzVJgI3c7f8LD48x3UBwD8jQ remotebuild@p22.lan"
  # black8
  "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIN26ByOXGj1laBJN6XsQN2DNS/VTxbATDqS7ArP8v/57 remotebuild@black8"
]

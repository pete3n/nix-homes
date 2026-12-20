# The remote builders every p22 client may send jobs to, for
# nixSpace.nix.remoteBuilders.machines.
#
# One list for the whole fleet: a builder that imports it skips its own entry
# (the module filters out its own host name), so black8 can use this list
# too and only ends up with metallic1.
#
# sshKeyFile is passed in because each client decrypts its own copy of the
# build key; the list itself is the same everywhere.
{ sshKeyFile }:
{
  black8 = {
    publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO70Au6FegohwKFygshDnN9TGll69m4cc1WXMqa8tXl/";
    systems = [ "x86_64-linux" ];
    inherit sshKeyFile;
    maxJobs = 28;
    speedFactor = 4;
  };

  # Native aarch64-darwin, plus aarch64-linux in Determinate Nix's Linux VM.
  # Much faster for aarch64-linux than qemu emulation on an x86 machine.
  metallic1 = {
    publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJu6xM4VIhpSzUKHC9Du1sm40RShE9BeB6jwYeA2+krj";
    # ssh expands the short name to metallic1.p22.lan before checking the
    # host key, so the key must be listed under that name too.
    aliases = [ "metallic1.p22.lan" ];
    systems = [
      "aarch64-darwin"
      "aarch64-linux"
    ];
    inherit sshKeyFile;
    maxJobs = 4;
    speedFactor = 2;
    # No kvm or nixos-test: macOS has no KVM, so those jobs must go to black8.
    supportedFeatures = [
      "big-parallel"
      "benchmark"
    ];
  };
}

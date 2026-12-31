terraform {
  required_version = ">= 1.9"
}

locals {
  flake    = "/home/gumbo/nixos"
  hosts = "/home/gumbo/nixos/hosts"
  ssh_key  = file("/home/gumbo/.ssh/temp")
}

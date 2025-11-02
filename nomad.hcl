data_dir   = "/opt/nomad"
bind_addr  = "0.0.0.0"
datacenter = "dc1"
region     = "default"

server {
  enabled          = true
  bootstrap_expect = 0
}

client {
  enabled = true
  # network_interface = "${network_interface}"
  host_volume "jellyfin-media" {
    path = "/opt/jellyfin/media"
    read_only = false
  }
  host_volume "jellyfin-config" {
    path = "/opt/jellyfin/config"
    read_only = false
  }
  host_volume "jellyfin-cache" {
    path = "/opt/jellyfin/cache"
    read_only = false
  }
  host_volume "makemkv-output" {
    path = "/opt/makemkv/output"
    read_only = false
  }
  host_volume "makemkv-config" {
    path = "/opt/makemkv/config"
    read_only = false
  }
  host_volume "makemkv-media" {
    path = "/opt/makemkv/media"
    read_only = false
  }
}

log_level = "INFO"

plugin "docker" {
  config {
    allow_privileged = true
    volumes {
      enabled = true
    }
  }
}

job "jellyfin-container" {
  datacenters = ["dc1"]
  type = "service"

  group "main" {
    count = 1


    network {
      port "http" {
        static = 8096
      }
    }

    task "jellyfin" {
      driver = "docker"

      config {
        image = "jellyfin/jellyfin:latest"
        ports = ["http"]
        privileged = true
      }

      resources {
        cpu    = 1024
        memory = 1024
      }

      volume_mount {
        volume      = "jellyfin-config"
        destination = "/config"
      }

      volume_mount {
        volume      = "jellyfin-cache"
        destination = "/cache"
      }

      volume_mount {
        volume      = "jellyfin-media"
        destination = "/media"
      }
    }

    volume "jellyfin-cache" {
      type      = "host"
      source    = "jellyfin-cache"
      read_only = false
    }

    volume "jellyfin-media" {
      type            = "host"
      source          = "jellyfin-media"
      read_only       = false
    }

    volume "jellyfin-config" {
      type      = "host"
      source    = "jellyfin-config"
      read_only = false
    }
  }
}

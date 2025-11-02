job "makemkv-server" {
  datacenters = ["dc1"]
  type     = "service"

  group "dvd" {
    count = 1

    network {
      port "http" {
        static = 5800
      }
    }

    task "server" {
      driver = "docker"

      config {
        image = "jlesage/makemkv:latest"
        ports = ["http"]

        # devices {
        #   host_path      = "/dev/sr0"
        #   container_path = "/dev/sr0"
        # }

        # devices {
        #   host_path      = "/dev/sg0"
        #   container_path = "/dev/sg0"
        # }
      }

      env {
        USER_ID                = "1000"
        GROUP_ID               = "1000"
        AUTO_DISC_RIPPER       = "1"
        AUTO_DISC_RIPPER_EJECT = "1"
      }

      resources {
        cpu    = 1024
        memory = 1024
      }

      volume_mount {
        volume      = "makemkv-config"
        destination = "/config"
      }
      volume_mount {
        volume      = "makemkv-media"
        destination = "/storage"
      }
      volume_mount {
        volume      = "makemkv-output"
        destination = "/output"
      }
      
    }
    volume "makemkv-config" {
      type      = "host"
      source    = "makemkv-config"
      read_only = false
    }
    volume "makemkv-media" {
      type      = "host"
      source    = "makemkv-media"
      read_only = false
    }

    volume "makemkv-output" {
      type      = "host"
      source    = "makemkv-output"
      read_only = false
    }
  }
}

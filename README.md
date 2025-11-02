# Nomad Jellyfin Starter

This project provides a simple setup to run Jellyfin and MakeMKV services using HashiCorp Nomad in development mode.

## Prerequisites

- [Nomad](https://www.nomadproject.io/downloads) installed
- [Docker](https://docs.docker.com/get-docker/) installed and running

## Project Structure

- `nomad.hcl` - Nomad agent configuration
- `jellyfin.hcl` - Jellyfin service job configuration
- `makemkv.hcl` - MakeMKV service job configuration

## Running Nomad Agent in Dev Mode

1. Start the Nomad agent in development mode:
   ```bash
   nomad agent -dev -config=nomad.hcl
   ```

2. The Nomad UI will be available at http://localhost:4646

## Deploying Services

### Deploy Jellyfin Service

```bash
nomad job run jellyfin.hcl
```

After deployment, Jellyfin will be accessible at http://localhost:8096

### Deploy MakeMKV Service

```bash
nomad job run makemkv.hcl
```

After deployment, MakeMKV web interface will be accessible at http://localhost:5800

## Required Directories

Before running the services, you'll need to create the following directories on your host system:

```bash
sudo mkdir -p /opt/jellyfin/media
sudo mkdir -p /opt/jellyfin/config
sudo mkdir -p /opt/jellyfin/cache
sudo mkdir -p /opt/makemkv/output
sudo mkdir -p /opt/makemkv/config
sudo mkdir -p /opt/makemkv/media

# Set appropriate permissions (optional but recommended)
sudo chown -R $(id -u):$(id -g) /opt/jellyfin
sudo chown -R $(id -u):$(id -g) /opt/makemkv
```

## Device Mounts for Optical Drives

If you plan to use MakeMKV with physical discs, you'll need to configure device mounts for your optical drive. The `makemkv.hcl` file contains commented examples for this:

```hcl
# devices {
#   host_path      = "/dev/sr0"
#   container_path = "/dev/sr0"
# }

# devices {
#   host_path      = "/dev/sg0"
#   container_path = "/dev/sg0"
# }
```

To enable optical drive access:
1. Uncomment these device blocks in `makemkv.hcl`
2. Modify the `host_path` values to match your system's optical drive paths
3. Common paths are `/dev/sr0` for DVD/Blu-ray drives and `/dev/sg0` for SCSI generic interface

You can find your optical drive paths using:
```bash
ls -l /dev/sr* /dev/sg*
```

## Stopping Services

To stop a running job:
```bash
nomad job stop <job-name>
```

Example:
```bash
nomad job stop jellyfin-container
nomad job stop makemkv-server
```

## Additional Commands

Check job status:
```bash
nomad job status
```

View job details:
```bash
nomad job status <job-name>
```

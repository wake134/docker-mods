# CrowdClient Docker Mod for LSIO qbittorrent image

This mod adds installs CrowdClient to enable CrowdNFO integration in qbittorrent. It also installs dependencies like `mediainfo` and a missing certificate, and sets up the necessary configuration files.

In the qbittorrent Docker arguments, set the environment variable `DOCKER_MODS=ghcr.io/wake134/docker-mods:qbittorrent-crowdclient` to apply this mod.
Please also define a `SCRIPT_DIR` variable (e.g. `SCRIPT_DIR="/path/to/your/scripts"`) to specify your qbittorrent script directory. If not set, it defaults to `/data/scripts`.
This does not change any qbittorrent settings, but tells the mod where to store the CrowdClient binary and configuration file. You still have to set a scripts directory in your qbittorrent settings.

For example, in your `docker-compose.yml`:

```yaml
---
services:
  qbittorrent:
    image: lscr.io/linuxserver/qbittorrent:latest
    container_name: qbittorrent
    environment:
      - PUID=1000
      - PGID=1000
      - TZ=Europe/Berlin
      - DOCKER_MODS=ghcr.io/wake134/docker-mods:qbittorrent-crowdclient
      - SCRIPT_DIR="/path/to/your/scripts"
    volumes:
      - /path/to/qbittorrent/config:/config
      - /path/to/incomplete/downloads:/incomplete-downloads #optional
      - /path/to/downloads:/downloads #optional
    ports:
      - 8080:8080
    restart: unless-stopped
```

If adding multiple mods, enter them in an array separated by `|`, such as `DOCKER_MODS=ghcr.io/wake134/docker-mods:qbittorrent-crowdclient|linuxserver/mods:dummy`

For further information and configuration steps, please refer to the [CrowdClient documentation](https://github.com/pixelhunterX/crowdclient-qbittorrent)
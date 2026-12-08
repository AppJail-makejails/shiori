# Shiori

Shiori is a simple bookmarks manager written in the Go language. Intended as a simple clone of Pocket. You can use it as a command line application or as a web application. This application is distributed as a single binary, which means it can be installed and used easily.

github.com/go-shiori/shiori

<img src="https://raw.githubusercontent.com/go-shiori/shiori/refs/heads/master/docs/assets/logos/shiori-logo-1024.png" width="30%" height="auto" alt="Shiori logo">

## How to use this Makejail

```console
$ mkdir -p /var/appjail-volumes/shiori
$ appjail oci run -Pd \
    -o overwrite=force \
    -o virtualnet=":<random> default" \
    -o nat \
    -o fstab="/var/appjail-volumes/shiori/data /var/db/shiori" \
    -o expose=8080 \
    ghcr.io/appjail-makejails/shiori shiori
```

Once Shiori is up and running, you can access its web interface at `http://shiori:8080` or `http://your-host-ip:8080` (from external hosts).

Another way to access your bookmarks is through the CLI:

```console
$ appjail oci exec shiori shiori print
WARN[2026-07-22T01:14:30-04:00] SHIORI_HTTP_SECRET_KEY is not set, using random value. This means that all sessions will be invalidated on server restart.
1. https://example.org
   > https://example.org

```

### Arguments (stage: build)

* `shiori_from` (default: `ghcr.io/appjail-makejails/shiori`): Location of OCI image. See also [OCI Configuration](#oci-configuration).
* `shiori_tag` (default: `latest`): OCI image tag. See also [OCI Configuration](#oci-configuration).

### Environment (OCI image)

* `SHIORI_HTTP_SECRET_KEY` (mandatory): Secret key for session signing. Without it, sessions are invalidated on every restart
* `PGID` (default: `1000`): Equivalent to `PUID` but for the Process Group ID.
* `PUID` (default: `1000`): Process User ID for the container's main process, allowing you to match the owner of files written to mounted host volumes to your host system's user. Writable volumes are changed based on this environment variable.
* `UMASK` (default: `0022`): Override default umask setting.

### Volumes

| Name | Owner | Group | Perm | Type | Mountpoint |
| --- | --- | --- | --- | --- | --- |
| appjail-7bbad674a1-var_db_shiori | `${PUID}` | `${PGID}` | - | - | /var/db/shiori |

## OCI Configuration

```yaml
build:
  variants:
    - tag: 15.1
      containerfile: Containerfile
      aliases: ["latest"]
      default: true
      args:
        FREEBSD_RELEASE: "15.1"
        NO_PKGCLEAN: "1"
      cache_dirs: ["pkgcache0:/var/cache/pkg"]
```

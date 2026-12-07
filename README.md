<<<<<<< HEAD
## Innovative Manufacturing

Manufacturing innovation transforms how products are designed, made, and delivered by applying new ideas, technologies, and processes such as AI, robotics, 3D printing, and smart factories to boost productivity, quality, and sustainability.
=======
# Cartheur manufacturing compendium

A dependency-free static site for [manufacturing-innovations.com](https://manufacturing-innovations.com/), the Cartheur manufacturing compendium.

## Local preview

Open `index.html` directly in a browser, or serve this directory with any static HTTP server.

The content reflects the controlled manufacturing workflow and board records in the adjacent `manufacturing` repository. It intentionally distinguishes product-vision families from approved release evidence.

## Deployment

The deployment mirrors the existing Animamea static-site pattern: Nginx serves only from the loopback interface, while the existing token-managed Cloudflare Tunnel exposes the domain. The updater polls GitHub `main` every 15 minutes, archives the exact fetched commit into an immutable release directory, and atomically switches the `current` symlink.

On the deployment host, run the following once from this checkout:

```sh
sudo useradd --system --user-group --home-dir /var/lib/manufacturing-innovations --shell /usr/sbin/nologin manufacturing-innovations-deploy
sudo install -d -o manufacturing-innovations-deploy -g manufacturing-innovations-deploy -m 0755 /usr/local/lib/manufacturing-innovations

sudo install -o root -g root -m 0644 deploy/manufacturing-innovations.nginx.conf /etc/nginx/sites-available/manufacturing-innovations.com
sudo ln -sfn /etc/nginx/sites-available/manufacturing-innovations.com /etc/nginx/sites-enabled/manufacturing-innovations.com
sudo install -o root -g root -m 0755 deploy/update-site.sh /usr/local/lib/manufacturing-innovations/update-site.sh
sudo install -o root -g root -m 0644 deploy/manufacturing-innovations-update.service /etc/systemd/system/manufacturing-innovations-update.service
sudo install -o root -g root -m 0644 deploy/manufacturing-innovations-update.timer /etc/systemd/system/manufacturing-innovations-update.timer

sudo systemctl daemon-reload
sudo nginx -t
sudo systemctl reload nginx
sudo systemctl enable --now manufacturing-innovations-update.timer
sudo systemctl start manufacturing-innovations-update.service
```

In the Cloudflare Tunnel dashboard, add both public hostnames to the existing tunnel, each targeting `http://127.0.0.1:8086`:

- `manufacturing-innovations.com`
- `www.manufacturing-innovations.com`

Verify the local Nginx route after the first release:

```sh
curl -I -H 'Host: manufacturing-innovations.com' http://127.0.0.1:8086/
```

Subsequent pushes to `main` deploy within 15 minutes. For an immediate update, run:

```sh
sudo systemctl start manufacturing-innovations-update.service
```
>>>>>>> fb619f3 (Add manufacturing innovations site)

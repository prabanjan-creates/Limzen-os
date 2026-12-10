# Limzen Maritime OS (Linux-Based Shipboard OS)

Built for **Limzen Exports Private Limited** (**Prabanjan Palani**), connecting with your maritime ecosystem (`ai.limzen.in`, `walkie.limzen.in`, and `marineatlas.limzen.in`).

## What's Inside This Package
1. `.github/workflows/build-limzen-maritime-os.yml` — Automated GitHub Actions pipeline that builds a bootable `amd64` live ISO (`Limzen-Maritime-OS-amd64.iso`) on Debian Bookworm with `limzen-ctl`, shipboard utilities, and a GitHub Release download.
2. `build-limzen-maritime-os.sh` — Local Linux script to configure `/etc/motd` and `/usr/local/bin/limzen-ctl` on an existing Debian/Ubuntu Linux system or VM.

## Quick Start via GitHub Actions (No Local Build Setup Needed)
1. In your GitHub repository, create `.github/workflows/build-limzen-maritime-os.yml` and paste the workflow contents.
2. Go to the **Actions** tab → **Build Limzen Maritime OS ISO** → **Run workflow**.
3. Once completed, download **`Limzen-Maritime-OS-amd64.iso`** from **Releases** (or **Artifacts**) and flash it to a USB drive using Rufus, balenaEtcher, or `dd` to boot on shipboard PCs/laptops.

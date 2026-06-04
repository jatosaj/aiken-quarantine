# mca installer scripts

Two macOS shell scripts that download, install, and run the `mca` application from a DMG image served over your local network, then clean up afterwards.

Both scripts do the same thing — they differ only in how they feed the `sudo` password to the privileged commands. Pick whichever fits your environment.

| Script | Interpreter | How it handles `sudo` |
|--------|-------------|------------------------|
| `mca_install.sh` | Bash | Pipes the password into `sudo -S` |
| `mca_install_expect.sh` | `expect` | Answers each interactive `Password:` prompt |

## What they do

Given a sudo password as the only argument, each script:

1. Mounts the DMG served from your server: `hdiutil attach http://<SERVER_ADDRESS>/mca.dmg`
2. Copies the mounted contents to `~/Desktop/mca`
3. Removes the macOS quarantine flag (`xattr -dr com.apple.quarantine`) so Gatekeeper lets the app run
4. Launches the `mca` app with `sudo`
5. Deletes `~/Desktop/mca` and ejects the DMG

The copy-to-Desktop-then-delete cycle means nothing is permanently installed — the app runs once and the working files are cleaned up.

## Setup

### On the server

Place `mca.dmg` in the shared image directory:

```
/awbshares/osximgs/mca.dmg
```

This is the default root directory served in the **aiken** environment, so a DMG placed here is reachable over HTTP at `http://<SERVER_ADDRESS>/mca.dmg`.

### In the scripts

Replace the placeholder `<SERVER_ADDRESS>` with your server's IP or hostname. The relevant line in each script is the `hdiutil attach` command:

```bash
hdiutil attach http://<SERVER_ADDRESS>/mca.dmg
```

> If you change the address, update **both** scripts to keep them in sync.

## Usage

Make the script executable (once), then run it with your sudo password:

```bash
chmod +x mca_install.sh
./mca_install.sh <password>
```

or, using the expect variant:

```bash
chmod +x mca_install_expect.sh
./mca_install_expect.sh <password>
```

Both print a usage message and exit if no password is supplied.

## Requirements

- macOS (uses `hdiutil`, `xattr`, and Gatekeeper-specific behavior)
- `sudo` privileges
- For `mca_install_expect.sh`: the `expect` utility installed
- The `mca.dmg` image reachable at `http://<SERVER_ADDRESS>/mca.dmg`

## Notes

- The password is passed as a command-line argument, so it may appear in your shell history and the system process list. Use in trusted environments only.
- The DMG address and the `~/Desktop/mca` working path are hardcoded; edit the scripts directly to change them.

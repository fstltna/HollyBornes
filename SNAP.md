# Publishing HollyBornes to the Snap Store

Only the game client is packaged. The matchmaking server is not part of the snap.

## 1. Build the executable (on your machine)
Hollywood is proprietary, so the Snap Store build farm cannot compile the game.
Compile it locally, with RapaGUI's linker plugin installed, then build the snap around it:

    ./build-client.sh        # runs: Hollywood HollyBornes.hws -compile prebuilt/HollyBornes -exetype linux64 -linkplugins
    snapcraft                # produces hollybornes_<version>_amd64.snap

Set `HOLLYWOOD=/path/to/Hollywood` if it is not on your PATH.

## 2. Test locally
    sudo snap install --dangerous ./hollybornes_*.snap
    hollybornes
Check that the window opens, sound plays, and online play connects.

## 3. Register and upload
    snapcraft register hollybornes
    snapcraft login
    snapcraft upload --release=stable hollybornes_*.snap

## Before you publish
- Add a `LICENSE` file with the full GPL-3.0 text (https://www.gnu.org/licenses/gpl-3.0.txt).
- The compiled binary bundles the Hollywood runtime and RapaGUI plugin. Confirm their
  redistribution terms allow shipping them in a free GPL game.
- Reviewers may ask about the `network` plug. It is needed for online play.
- Settings are saved in the snap's per-user data folder.
- If the name `hollybornes` is taken, change `name:` in `snap/snapcraft.yaml`.
- ARM: compile with `-exetype linuxarm64`, then add `arm64:` under `platforms:`.

## Not tested
`snapcraft` and Hollywood are not available where this was written, so the build, the
GTK runtime pairing with RapaGUI, and sound under confinement have never been run.
If the app fails to start, run `snap run --shell hollybornes` and check for missing
libraries. Add `stage-packages` for anything RapaGUI needs.

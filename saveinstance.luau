# oreange decomp (UniversalSynSaveInstance fork)

A saveinstance / saveplace script that also decompiles meshes, textures, sounds
and animations into a local folder next to the saved file, and rewrites asset
references so the saved `.rbxl` / `.rbxm` works offline.

## What changed in this build

- **UniversalSynSaveInstance backend**
  `USSI_URL` now points at
  `https://raw.githubusercontent.com/rbxlx/UniversalSynSaveInstance/main/saveinstance.luau`
  instead of the old oreange-decomp `saveinstance.luau`.

- **UI hidden by default**
  The Tween/status overlay is gone. A new `HideUI` option (default `true`) skips
  building it entirely. Set `HideUI = false` to get the old orange overlay back.

- **Failure-safe**
  The ussi download is validated (must be Lua, not HTML), the chunk is compiled
  and env-wrapped, and the whole save step is wrapped in `pcall`. Any failure is
  printed and reported without killing the executor session.

## Usage

Load the script, then call either entry point:

```lua
-- full place
saveplace({
    FilePath = "myplace.rbxl",
    SaveMeshes = true,
    SaveImages = true,
    SaveSounds = true,
    SaveAnimations = true,
    SaveAnimationsAsFiles = false, -- inline baked into rbxm
    HideUI = true,                 -- default
})

-- a single instance / model
saveinstance(workspace.Model, {
    FilePath = "model.rbxm",
    HideUI = true,
})

# Install and test the proof of concept

## Requirements

- 3ds Max with a registered Wavefront OBJ exporter (the exporter is not bundled here).
- Python 3 for the local static server.
- A modern browser with WebGL and network access to jsDelivr for the pinned Three.js modules.

No Corona plug-in or Corona-specific API is used by this prototype. Keep your final-render scene and Corona settings in Max; the preview intentionally does not alter them.

## Setup

1. Clone this repository and open its `preview` folder in a terminal.
2. Start a local server:
   - Windows: `py -m http.server 8765`
   - macOS/Linux: `python3 -m http.server 8765`
3. Open `http://localhost:8765/` in a browser. The browser should display the amber **PREVIEW ONLY — NOT CORONA** label.
4. In a disposable 3ds Max scene, run `examples/test-scene.ms` from the checkout to build a simple room-like test scene. It resets the currently open Max scene.
5. Run `maxscript/export-preview.ms`. In the save dialog, choose this repository's `preview` directory and save exactly as `scene.obj`. Keep the generated `scene.mtl` beside it.
6. The browser should load the scene and allow orbit, pan, and zoom. Move or recolor an object in Max, export again to the same `scene.obj`, and confirm the viewer reloads within a few seconds.

## What this test does not prove

The POC sends a full-scene OBJ snapshot only when the user explicitly exports. It does not synchronize the Max viewport camera, Corona lights, Corona materials/maps, modifiers that the OBJ exporter cannot evaluate, or unsupported renderer features. The displayed camera is controlled in the browser. Do not use a successful OBJ export as evidence of Corona compatibility, performance, or feature parity.

If export fails, check that the OBJ exporter is installed, that the output folder exists and is writable, and that the file extension is `.obj`. If geometry appears but colors do not, inspect the generated MTL and the OBJ exporter's material options.

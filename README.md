# Max Live Preview

A small open-source proof of concept for exporting a 3ds Max scene to a local interactive geometry preview. 3ds Max remains the authoring source; Corona remains the final renderer. This is **not** a Corona real-time renderer or a D5/Lumion replacement.

## What the prototype does

1. Run `maxscript/export-preview.ms` in 3ds Max.
2. Save the OBJ as `preview/scene.obj` in this checkout (the exporter should also write `scene.mtl`).
3. Start the local preview server using the instructions in [`preview/README.md`](preview/README.md).
4. Orbit/pan/zoom in the browser. After exporting again, the page detects the changed OBJ and reloads it automatically.

It is deliberately a one-way, manual export loop: geometry is transferred through the installed Wavefront OBJ exporter; the viewer uses Three.js with simple rasterized lighting. It does not stream every edit as it happens, send the browser camera back to Max, or reproduce Corona shading. OBJ does not carry the full 3ds Max scene, and material fidelity depends on what the installed OBJ exporter can represent.

## Feasibility at a glance

- **Corona Interactive Rendering (IR):** useful for progressive look development within Max. It still evaluates Corona's path-traced scene and shares machine resources; render time and convergence depend on scene complexity, CPU/GPU availability, memory, and settings. It is not a guaranteed real-time viewport at D5/Lumion frame rates.
- **Fast real-time preview:** feasible by translating the scene to a separate real-time renderer. The preview is an approximation, not a second Corona session.
- **Existing bridges:** D5 Sync and Lumion LiveSync provide vendor-owned 3ds Max synchronization into their respective applications where supported. Unreal's Datasmith exporter and Direct Link are another route to Unreal/Twinmotion. These integrations do not expose a general-purpose public renderer API, and none promises Corona-equivalent output.
- **Public API boundary:** MAXScript and the 3ds Max SDK can inspect/manipulate scenes, run exporters, and build tools. A focused MAXScript exporter is a practical prototype; robust change notifications, incremental updates, and a dockable UI are better suited to a compiled 3ds Max SDK plugin plus a companion preview application. No public API can make Corona itself render at the speed or with the rendering model of a real-time engine.

See [`docs/feasibility.md`](docs/feasibility.md) for the architecture tradeoffs, limits, and source links; see [`docs/roadmap.md`](docs/roadmap.md) for staged scope.

## Compatibility and status

This repository is an **untested prototype**. It has not been run inside 3ds Max or against a Corona installation, and no version/performance claims are made. It depends on a working Wavefront OBJ exporter registered in 3ds Max. The viewer needs a modern browser and an internet connection to load the pinned Three.js modules from jsDelivr. See [development and test procedure](preview/README.md).

The exporter is renderer-agnostic: it does not call Corona APIs. Corona-specific materials, maps, lights, modifiers, render effects, and other features may be omitted, flattened, or translated approximately by OBJ. Always compare the preview with a Corona render before relying on it.

## Repository layout

```text
maxscript/export-preview.ms   One-shot whole-scene OBJ export
examples/test-scene.ms        Procedural geometry/material smoke-test scene
preview/index.html            Local Three.js viewer with file-change polling
preview/README.md             Installation and manual test procedure
docs/feasibility.md           Research and public-API boundaries
docs/roadmap.md               MVP and future roadmap
```

## License

MIT. Autodesk, Chaos, Unreal Engine, Twinmotion, and D5 Render are trademarks of their respective owners. This project is independent and is not endorsed by them. See [`LICENSE`](LICENSE).

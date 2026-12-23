# Feasibility and technical boundaries

## Assessment

A D5/Lumion-like *workflow* is feasible: keep 3ds Max as the source, synchronize a translated scene into a real-time renderer, and use Corona for final output. A D5/Lumion-like *Corona renderer* is not something a plug-in can unlock through the public Corona integration. Corona Interactive Rendering remains Corona rendering, not a rasterized/realtime engine; it gives responsive progressive feedback when the machine and scene permit, but does not promise a fixed frame rate or convergence time.

Rendering quality and speed differ because real-time renderers trade or approximate parts of offline path tracing: lower samples, temporal/spatial denoising, screen-space effects, baked/probe lighting, simplified materials, or engine-specific ray tracing. The precise tradeoff depends on the renderer and hardware. Preview and final images should therefore be treated as separate outputs.

## Existing capabilities and bridges

| Need | Existing route | What it means / limitation |
|---|---|---|
| Interactive look development in Max | Corona Interactive Rendering in Corona for 3ds Max | Progressive Corona render updated for scene changes; useful for iteration, but not equivalent to a game-engine viewport and not a guaranteed D5/Lumion frame rate. |
| Scene export from Max | MAXScript exporters and installed interchange exporters (OBJ/FBX/glTF depending on Max release and installed components) | Practical for one-way snapshots. Interchange formats only carry features they define and the exporter maps; Corona-specific shader graphs and renderer settings are not generally portable as-is. |
| Live scene update into D5 Render or Lumion | Their respective 3ds Max synchronization plugins (D5 Sync / Lumion LiveSync, where offered for the installed versions) | Existing vendor-supported routes if the goal is to use those applications directly. They are product integrations, not public adapters that an independent plug-in can reuse; verify version support and material conversion in each vendor's current docs. |
| Live scene update into Unreal / Twinmotion | Datasmith 3ds Max exporter with Unreal Direct Link | An established external real-time route. Requires matching exporter/application versions and does not guarantee Corona material/light parity. Confirm current Datasmith feature support for the exact Corona objects in a test file. |
| Custom synchronization | MAXScript and the 3ds Max SDK plus a companion process | MAXScript is enough for a button-driven exporter. A production-quality live link needs a stable scene protocol, change tracking, asset transfer, error reporting, reconnection, and the companion renderer. A native SDK plug-in is likely needed for efficient/incremental notifications and UI integration. |
| Preview renderer | Unreal, Unity, Godot, or a custom WebGL/real-time renderer | Must be a separate rendering engine/application. This project uses a very small Three.js raster preview, not a feature-complete archviz renderer. |

3ds Max MAXScript and SDK APIs can inspect and modify scene objects and invoke exporters; that does not expose Corona's internal rendering implementation as a freely replaceable real-time backend. A renderer integration or separate engine is required to change the rendering model. A public/export format should be used instead of depending on undocumented Corona internals.

## Proposed architecture

**Prototype:** MaxScript button/command → installed OBJ exporter → `scene.obj`/`scene.mtl` in a local folder → browser viewer polls the file timestamp and reloads → Three.js rasterizes the translated mesh. This deliberately tests the risky first seam—exporting geometry and viewing updates—without pretending to synchronize every parameter.

**Practical product direction:**

1. Max-side exporter/adapter enumerates nodes, evaluated geometry, transforms, cameras, lights, materials, texture paths, and an explicit list of unsupported features.
2. Serialize snapshots first (glTF is a useful candidate for standard geometry/materials; Datasmith is preferable when targeting Unreal). Add incremental messages only after stable IDs and full snapshots work.
3. A companion application owns the real-time renderer, asset cache, camera controls, mapping rules, and preview/final status indicator. It should never silently overwrite Corona settings.
4. Keep Corona as the final renderer. Expose preview quality controls separately and visibly label approximations and unsupported data.

A MaxScript-only tool is ideal for the first prototype, but is not the final solution for robust low-latency synchronization. A C++ 3ds Max SDK plug-in can provide deeper integration; a companion app is needed for an independently running renderer and UI. A hybrid is the realistic end state.

## Fidelity and unsupported-feature reporting

The preview should report categories rather than imply exact conversions. At minimum distinguish: fully translated, approximated, omitted, and export error. Initial checks should call out Corona-specific materials/maps, unsupported procedural maps, displacement, render-time modifiers, Corona lights/sky/volume effects, render effects, proxies/scatter systems, and external textures that are missing or not copied. The exact support list must be built and tested per format, engine, and version; the current OBJ prototype does not implement these diagnostics.

Preview and final settings must remain distinct in both UI and documentation: preview renderer/quality, active preview camera, supported mappings, and any disabled features versus Corona renderer, camera, materials, lighting, and output settings. Do not save approximation values back into the authored scene without an explicit user action.

## Features now, research, and not feasible through this approach

**Implementable now:** one-shot geometry export from MaxScript; local viewer with orbit/pan/zoom; automatic refresh after explicit export; simple interchange material colors where OBJ/MTL supports them; deterministic sample scene; visible preview-vs-Corona warning.

**Needs further research/testing:** exact support and install paths for OBJ/glTF exporters per Max release; evaluated stack and instancing behavior; camera conventions/units; Corona Physical Material and map translation to glTF/Datasmith; lights, IES, environment, exposure, displacement, proxies/scatter, animation, and texture path collection; direct-link behavior for the exact Datasmith/Unreal/Corona combination; performance with production scenes.

**Not feasible through public APIs alone:** making Corona IR into a D5/Lumion-speed renderer; guaranteeing identical Corona and real-time-engine pixels; transferring arbitrary plug-in shader graphs losslessly into another renderer; and claiming compatibility/performance without testing against actual Max, Corona, exporter, engine, and hardware versions. A new renderer, Corona-supported integration, or separate engine is required for a genuinely real-time output path.

## Sources (official documentation entry points)

- Autodesk, [MAXScript Help](https://help.autodesk.com/view/MAXDEV/2025/ENU/) and [3ds Max Developer Help](https://help.autodesk.com/view/3DSMAX/2025/ENU/): scripting, SDK, scene access, and exporter/plugin APIs. These are entry points; use the version selector for the installed Max release.
- Chaos, [Corona for 3ds Max documentation](https://docs.chaos.com/display/CRMAX): Corona rendering and integration features, including Interactive Rendering. The exact page and supported behavior vary by Corona release.
- D5 Render, [official downloads](https://www.d5render.com/download): check current 3ds Max plug-in availability and supported version in the bundled vendor documentation.
- Lumion, [official plugins](https://lumion.com/product/plugins): check current 3ds Max LiveSync availability and supported version in the bundled vendor documentation.
- Epic Games, [Datasmith 3ds Max Exporter](https://dev.epicgames.com/documentation/en-us/unreal-engine/datasmith-3ds-max-exporter-plugin) and [Datasmith Direct Link](https://dev.epicgames.com/documentation/en-us/unreal-engine/datasmith-direct-link-in-unreal-engine): external Max-to-Unreal scene transfer/update route.
- Three.js, [OBJLoader](https://threejs.org/docs/#examples/en/loaders/OBJLoader), [MTLLoader](https://threejs.org/docs/#examples/en/loaders/MTLLoader), and [OrbitControls](https://threejs.org/docs/#examples/en/controls/OrbitControls): the open-source preview viewer components.

**Assumptions/status:** this assessment describes the public integration model and the cited documentation entry points. The tool has not been tested with a 3ds Max/Corona installation; consult the release-specific help and run the test procedure before stating compatibility. Datasmith support for Corona-specific features is explicitly treated as something to verify, not assumed.

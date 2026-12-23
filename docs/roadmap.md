# Scope and roadmap

## MVP (first testable release)

- MaxScript command exports a whole-scene OBJ snapshot through the installed exporter.
- Local viewer loads OBJ/MTL, supports orbit/pan/zoom, detects a changed export, and visibly labels itself as a non-Corona preview.
- A procedural sample scene and repeatable manual test procedure.
- Publish only after a manual test on a named 3ds Max release and record the actual exporter/material behavior. The current repository is an unverified proof of concept, not a compatibility release.

**Acceptance checks:** the test scene exports without a script error; expected meshes appear; at least supported simple materials appear; re-exporting after a geometry/material change refreshes the browser; no Corona render settings are modified. Record failures and platform/version details.

## Later, gated by evidence

1. **Exporter audit:** test installed OBJ and supported glTF export on a version matrix; compare mesh transforms, normals, units, material names/colors, and missing assets.
2. **Scene protocol:** move to glTF/JSON with stable node IDs, cameras, supported standard materials, light approximations, asset references, and a warning report. Retain full snapshot as recovery.
3. **Interactive synchronization:** Max-side debounce/coalescing and local companion service; first sync camera and transforms, then geometry/material deltas. Explicit pause/resync/error states.
4. **Engine adapters:** choose one open/documented target based on supported APIs and licensing. Unreal Datasmith/Direct Link is a strong existing route to evaluate, not a presumed Corona bridge. Avoid maintaining multiple render backends before the first one is validated.
5. **Compatibility and release:** test named Max, Corona, exporter, engine, OS, and GPU combinations; publish a support matrix and measured performance methodology.
6. **Feature diagnostics:** categorized conversion report with examples and actionable warnings for unsupported Corona features and missing dependencies.

## Compatibility plan

- The current script is intended to be version-agnostic, but is **not verified** against any 3ds Max or Corona release. It requires a working OBJ exporter; the Corona version is not directly used by this OBJ-only prototype.
- Before calling a combination supported, test the sample-scene export and browser refresh on that exact 3ds Max build, OS, and OBJ exporter. Record whether simple materials export and note limitations.
- For a future Corona-aware adapter, test each supported Corona release only with the 3ds Max versions that Chaos lists as compatible. Track Max build, Corona build, export format/plugin version, OS, and preview-engine version as separate matrix fields.
- Initially support only combinations with repeatable smoke-test results. Add new annual Max/Corona releases after testing rather than assuming old scripts or material mappings remain compatible.

## Out of scope for the prototype

- Matching Corona final pixels or exposing Corona internals.
- Fully automatic synchronization of every Max property.
- A D5/Lumion-quality renderer, asset library, path-tracing implementation, or real-time denoiser.
- Silent scene conversion that changes authored/final-render settings.

# Parcel S2: the circle, the sphere S², the torus

Brief for one agent. Size: **medium** (3 rows, easy values, two medium results). Depends on: the property
phase being integrated; parcel R for checking the torus before `circle` is promoted. Starts at once.

Read: `CLAUDE.md`; `content/README.md` ("Spaces", "Values", "Results", "Adding a space"); `content/STYLE.md`;
`notes/grid-completion/batch-1/research.md` §1 (rows `circle`, `sphere`, `torus`), §1.3, §4.

## How to work

Worklist `uv run python -m topology_by_example.remaining --pibase S000170` (S000169, S000224). Scaffold:
`uv run tools/new_space.py circle --pibase S000170 --lean-type "Circle"`;
`uv run tools/new_space.py sphere --pibase S000169 --lean-type "Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1"`;
`uv run tools/new_space.py torus --pibase S000224 --construction "product(circle, circle)"`. Records in
`staging/spaces/<id>/`, Lean in the scaffolded `lean/TopologyByExample/Wip/<Name>.lean`; check with
`remaining <id>` and `uv run tools/new_space.py <id> --check`. Do not promote or edit `content/`.

## Values to assert

| row | value | proof |
|---|---|---|
| circle | metrizable, compact, path connected | `lean: instance` (verified) |
| | locally path connected | `ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 1)) Circle` (verified to compile) |
| | *infinite* (secondary `finite`: false) | easy |
| sphere | metrizable, compact | `lean: instance` (`Metric.sphere.compactSpace`) |
| | path connected | `isPathConnected_sphere` (rank 3 > 1) |
| | locally path connected | `ChartedSpace.locallyPathConnectedSpace` with Mathlib's charted-space instance on the sphere |
| | *infinite* | easy |
| torus | nothing | product transfers |

Side conditions `nonempty`, `nontrivial` on circle and sphere (`lean: instance` where found).

## Results (research §4)

Circle: the fundamental group is ℤ (Mathlib `AddCircle.windingNumberIso`, transported along
`AddCircle.homeomorphCircle`; medium); the circle is the one-point compactification of the line
(`onePointEquivSphereOfFinrankEq` for the unit sphere of `EuclideanSpace ℝ (Fin 2)`, then a homeomorphism
to `Circle`; medium); not homeomorphic to any interval (removing a point leaves it connected; easy).
Sphere: the one-point compactification of the plane (`onePointEquivSphereOfFinrankEq`, easy); not
homeomorphic to the circle (removing two points disconnects the circle but not the sphere; medium).
Torus: a compact abelian group (easy); fundamental group ℤ² only if it comes cheaply from Mathlib's
product of fundamental groupoids (optional). Skip simple connectedness of S².

## Done when

As parcel S1: no unsettled cell, Wip files clean, hand back value / result → declaration, commit your files.

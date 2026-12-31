---
name: Torsion-free fundamental groups from simply connected neighbourhoods in finite-dimensional R₀ spaces
kind: implication
hypotheses: [weakly-locally-simply-connected, r0, finite-dimensional, aspherical, meta-lindelof]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_compact_points
lean_proof: >-
  TopologyByExample.Escape.of_compact_points
  (fun _ ↦ isCompact_closure_singleton)
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1)
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[meta-Lindelöf](../properties/meta-lindelof.md). Suppose $X$ is [$R_0$](../properties/r0.md).
If $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md),
then it has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The closure of a point consists of points topologically
indistinguishable from it. Any open set containing the point covers
its closure, so the closure is compact.

Within the interior of a simply connected neighbourhood, any two paths
with the same endpoints are homotopic relative to those endpoints in
the larger neighbourhood. Apply the
[path homotopy criterion](finite-dimension-compact-points-torsion.md). $\blacksquare$

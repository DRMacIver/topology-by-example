---
name: Torsion-free fundamental groups from simply connected neighbourhoods in finite-dimensional van Douwen D-spaces
kind: implication
hypotheses: [weakly-locally-simply-connected, van-douwen-d-space, finite-dimensional, aspherical, meta-lindelof]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_compact_points
lean_proof: >-
  TopologyByExample.Escape.of_compact_points
  (TopologyByExample.Escape.kernel_points h2)
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1)
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[meta-Lindelöf](../properties/meta-lindelof.md). Suppose $X$ has
the [D-space property of van Douwen](../properties/van-douwen-d-space.md).
If $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md),
then it has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

In finite dimension the D-space property gives
[compact point closures](finite-dimensional-compact-point-closures.md).

Within the interior of a simply connected neighbourhood, any two paths
with the same endpoints are homotopic relative to those endpoints in
the larger neighbourhood. Apply the
[path homotopy criterion](finite-dimension-compact-points-torsion.md). $\blacksquare$

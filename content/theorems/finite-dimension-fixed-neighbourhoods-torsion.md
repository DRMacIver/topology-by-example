---
name: Torsion-free fundamental groups from simply connected neighbourhoods in finite-dimensional spaces with the fixed point property
kind: implication
hypotheses: [weakly-locally-simply-connected, fixed-point-property, finite-dimensional, aspherical, meta-lindelof]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_compact_points
lean_proof: >-
  TopologyByExample.Escape.of_compact_points
  TopologyByExample.Escape.fixed_points
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1)
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[meta-Lindelöf](../properties/meta-lindelof.md). Suppose $X$ has
the [fixed point property](../properties/fixed-point-property.md).
If $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md),
then it has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The fixed point property gives each point a
[closed specialisation](fixed-point-property-closed-specialization.md).
In finite dimension this implies
[compact point closures](finite-dimensional-compact-point-closures.md).

Within the interior of a simply connected neighbourhood, any two paths
with the same endpoints are homotopic relative to those endpoints in
the larger neighbourhood. Apply the
[path homotopy criterion](finite-dimension-compact-points-torsion.md). $\blacksquare$

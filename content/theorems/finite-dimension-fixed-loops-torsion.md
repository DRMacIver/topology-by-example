---
name: Torsion-free fundamental groups from local path connectivity in finite-dimensional spaces with the fixed point property
kind: implication
hypotheses: [semilocally-simply-connected, fixed-point-property, locally-path-connected, finite-dimensional, aspherical, meta-lindelof]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.loops_of_compact_points
lean_proof: >-
  TopologyByExample.Escape.loops_of_compact_points
  TopologyByExample.Escape.fixed_points
  h1
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[meta-Lindelöf](../properties/meta-lindelof.md). Suppose $X$ has
the [fixed point property](../properties/fixed-point-property.md).
If $X$ is [locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md),
then it has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The fixed point property gives each point a
[closed specialisation](fixed-point-property-closed-specialization.md).
In finite dimension this implies
[compact point closures](finite-dimensional-compact-point-closures.md).

At a given point take an open path connected neighbourhood in which
loops based there contract in the whole space. Conjugating by a path
in the neighbourhood gives the same conclusion at every basepoint.
Hence paths there with common endpoints are homotopic in the whole
space relative to those endpoints. Apply the
[path homotopy criterion](finite-dimension-compact-points-torsion.md). $\blacksquare$

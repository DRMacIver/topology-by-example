---
name: 'Simply connected neighbourhoods and torsion in finite-dimensional meta-Lindelöf spaces with the fixed-point property'
kind: implication
hypotheses: [weakly-locally-simply-connected, fixed-point-property, meta-lindelof, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_fixed
lean_proof: >-
  TopologyByExample.Escape.of_fixed
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[meta-Lindelöf](../properties/meta-lindelof.md) and
[weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
If $X$ has the [fixed-point property](../properties/fixed-point-property.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The fixed-point property supplies [closed specialisations](fixed-point-property-closed-specialization.md).
Each singleton closure is therefore [compact](finite-dimensional-compact-point-closures.md)
by finite dimension.

In the interior of a simply connected neighbourhood, paths with
common endpoints are homotopic relative to those endpoints in
the larger neighbourhood and hence in $X$.
The [criterion with countably compact point closures](finite-dimension-point-closures-path-torsion.md)
now applies. $\blacksquare$

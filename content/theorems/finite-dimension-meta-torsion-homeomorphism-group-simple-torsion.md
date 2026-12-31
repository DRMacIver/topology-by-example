---
name: 'Simply connected neighbourhoods and torsion in finite-dimensional meta-Lindelöf spaces with finite orbit height'
kind: implication
hypotheses: [weakly-locally-simply-connected, torsion-homeomorphism-group, finitely-many-orbits, meta-lindelof, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_orbits
lean_proof: >-
  TopologyByExample.Escape.of_orbits
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[meta-Lindelöf](../properties/meta-lindelof.md) and
[weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
If $X$ has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each singleton closure contains a
[minimal closed class](torsion-finite-orbits-minimal-specialisation.md).
Thus the singleton closures are
[compact in finite dimension](finite-dimension-minimal-classes-compact-point-closures.md).

In the interior of a simply connected neighbourhood, paths with
common endpoints are homotopic relative to those endpoints in
the larger neighbourhood and hence in $X$.
The [criterion with countably compact point closures](finite-dimension-point-closures-path-torsion.md)
now applies. $\blacksquare$

---
name: 'Simply connected neighbourhoods and torsion in finite-dimensional meta-Lindelöf $R_0$ spaces'
kind: implication
hypotheses: [weakly-locally-simply-connected, r0, meta-lindelof, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_r0
lean_proof: >-
  TopologyByExample.Escape.of_r0
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[meta-Lindelöf](../properties/meta-lindelof.md) and
[weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
If $X$ is [$R_0$](../properties/r0.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

In an $R_0$ space a singleton closure consists of indistinguishable
points, so any open cover of it has a one-member subcover.

In the interior of a simply connected neighbourhood, paths with
common endpoints are homotopic relative to those endpoints in
the larger neighbourhood and hence in $X$.
The [criterion with countably compact point closures](finite-dimension-point-closures-path-torsion.md)
now applies. $\blacksquare$

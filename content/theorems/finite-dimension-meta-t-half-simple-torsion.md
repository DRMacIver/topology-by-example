---
name: 'Simply connected neighbourhoods and torsion in finite-dimensional meta-Lindelöf $T_{1/2}$ spaces'
kind: implication
hypotheses: [weakly-locally-simply-connected, t-half, meta-lindelof, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_half
lean_proof: >-
  TopologyByExample.Escape.of_half h2
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[meta-Lindelöf](../properties/meta-lindelof.md) and
[weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
If $X$ is [$T_{1/2}$](../properties/t-half.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each point [specialises to a closed point](t-half-closed-specialisations.md).
In finite dimension this gives [compact singleton closures](finite-dimensional-compact-point-closures.md).

In the interior of a simply connected neighbourhood, paths with
common endpoints are homotopic relative to those endpoints in
the larger neighbourhood and hence in $X$.
The [criterion with countably compact point closures](finite-dimension-point-closures-path-torsion.md)
now applies. $\blacksquare$

---
name: 'Semilocal contractions and torsion in finite-dimensional meta-Lindelöf D-spaces'
kind: implication
hypotheses: [semilocally-contractible, van-douwen-d-space, meta-lindelof, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_vanDouwen
lean_proof: >-
  TopologyByExample.Escape.of_vanDouwen h2
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[meta-Lindelöf](../properties/meta-lindelof.md) and
[semilocally contractible](../properties/semilocally-contractible.md).
If $X$ is a [D-space](../properties/van-douwen-d-space.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

A D-space has a [closed specialisation of each point](d-space-closed-subset-point.md). In finite
dimension this gives [compact singleton closures](finite-dimensional-compact-point-closures.md).

In a neighbourhood whose inclusion is nullhomotopic, paths with
the same endpoints are homotopic in $X$ relative to their endpoints.
Indeed, each represents the track of the initial point followed by
the reverse track of the final point. We can use the interior of
this neighbourhood.
The [criterion with countably compact point closures](finite-dimension-point-closures-path-torsion.md)
now applies. $\blacksquare$

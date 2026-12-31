---
name: 'Semilocal contractions and torsion in finite-dimensional meta-Lindelöf $R_0$ spaces'
kind: implication
hypotheses: [semilocally-contractible, r0, meta-lindelof, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_r0
lean_proof: >-
  TopologyByExample.Escape.of_r0
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[meta-Lindelöf](../properties/meta-lindelof.md) and
[semilocally contractible](../properties/semilocally-contractible.md).
If $X$ is [$R_0$](../properties/r0.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

In an $R_0$ space a singleton closure consists of indistinguishable
points, so any open cover of it has a one-member subcover.

In a neighbourhood whose inclusion is nullhomotopic, paths with
the same endpoints are homotopic in $X$ relative to their endpoints.
Indeed, each represents the track of the initial point followed by
the reverse track of the final point. We can use the interior of
this neighbourhood.
The [criterion with countably compact point closures](finite-dimension-point-closures-path-torsion.md)
now applies. $\blacksquare$

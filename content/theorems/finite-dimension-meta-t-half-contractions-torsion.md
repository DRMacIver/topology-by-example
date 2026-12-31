---
name: 'Semilocal contractions and torsion in finite-dimensional meta-Lindelöf $T_{1/2}$ spaces'
kind: implication
hypotheses: [semilocally-contractible, t-half, meta-lindelof, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_half
lean_proof: >-
  TopologyByExample.Escape.of_half h2
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[meta-Lindelöf](../properties/meta-lindelof.md) and
[semilocally contractible](../properties/semilocally-contractible.md).
If $X$ is [$T_{1/2}$](../properties/t-half.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each point [specialises to a closed point](t-half-closed-specialisations.md).
In finite dimension this gives [compact singleton closures](finite-dimensional-compact-point-closures.md).

In a neighbourhood whose inclusion is nullhomotopic, paths with
the same endpoints are homotopic in $X$ relative to their endpoints.
Indeed, each represents the track of the initial point followed by
the reverse track of the final point. We can use the interior of
this neighbourhood.
The [criterion with countably compact point closures](finite-dimension-point-closures-path-torsion.md)
now applies. $\blacksquare$

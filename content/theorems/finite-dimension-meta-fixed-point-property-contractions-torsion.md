---
name: 'Semilocal contractions and torsion in finite-dimensional meta-Lindelöf spaces with the fixed-point property'
kind: implication
hypotheses: [semilocally-contractible, fixed-point-property, meta-lindelof, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_fixed
lean_proof: >-
  TopologyByExample.Escape.of_fixed
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[meta-Lindelöf](../properties/meta-lindelof.md) and
[semilocally contractible](../properties/semilocally-contractible.md).
If $X$ has the [fixed-point property](../properties/fixed-point-property.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The fixed-point property supplies [closed specialisations](fixed-point-property-closed-specialization.md).
Each singleton closure is therefore [compact](finite-dimensional-compact-point-closures.md)
by finite dimension.

In a neighbourhood whose inclusion is nullhomotopic, paths with
the same endpoints are homotopic in $X$ relative to their endpoints.
Indeed, each represents the track of the initial point followed by
the reverse track of the final point. We can use the interior of
this neighbourhood.
The [criterion with countably compact point closures](finite-dimension-point-closures-path-torsion.md)
now applies. $\blacksquare$

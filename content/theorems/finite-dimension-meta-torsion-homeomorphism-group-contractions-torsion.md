---
name: 'Semilocal contractions and torsion in finite-dimensional meta-Lindelöf spaces with finite orbit height'
kind: implication
hypotheses: [semilocally-contractible, torsion-homeomorphism-group, finitely-many-orbits, meta-lindelof, finite-dimensional, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_orbits
lean_proof: >-
  TopologyByExample.Escape.of_orbits
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1)
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[meta-Lindelöf](../properties/meta-lindelof.md) and
[semilocally contractible](../properties/semilocally-contractible.md).
If $X$ has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each singleton closure contains a
[minimal closed class](torsion-finite-orbits-minimal-specialisation.md).
Thus the singleton closures are
[compact in finite dimension](finite-dimension-minimal-classes-compact-point-closures.md).

In a neighbourhood whose inclusion is nullhomotopic, paths with
the same endpoints are homotopic in $X$ relative to their endpoints.
Indeed, each represents the track of the initial point followed by
the reverse track of the final point. We can use the interior of
this neighbourhood.
The [criterion with countably compact point closures](finite-dimension-point-closures-path-torsion.md)
now applies. $\blacksquare$

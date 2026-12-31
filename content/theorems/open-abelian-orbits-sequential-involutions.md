---
name: 'Homeomorphisms of sequential Čech-complete or countably compact Baire spaces with open orbits are involutions when they commute'
kind: general
concerns:
  properties: [open-orbits, abelian-homeomorphism-group, countably-compact, baire, t2, sequential, cech-complete, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.CechOrCountablyCompactBaire.involutive
---
## Statement

Suppose a [sequential](../properties/sequential.md) space $X$ has
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ is [Čech complete](../properties/cech-complete.md), or
[countably compact](../properties/countably-compact.md),
[Baire](../properties/baire.md) and [Hausdorff](../properties/t2.md),
then every homeomorphism of $X$ squares to the identity.

## Proof

Each orbit admits a [group structure with sequential division](open-abelian-orbits-sequential-division.md).
Taking the numerator equal to $1$ gives sequential continuity of
inversion. Each orbit is closed and hence sequential, so inversion
is continuous.

Every orbit is homogeneous with abelian homeomorphism group, hence
[uniquely homogeneous](homogeneous-abelian-homeo-implies-uniquely-homogeneous.md).
Each homeomorphism of $X$ preserves every orbit and its restriction
[squares to the identity](uniquely-homogeneous-group-involutions.md)
there. The same follows on $X$.
$\blacksquare$

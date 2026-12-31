---
name: 'Commuting homeomorphisms of Čech-complete spaces with open orbits are involutions'
kind: general
concerns:
  properties: [cech-complete, abelian-homeomorphism-group, open-orbits, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.involutive_of_cech
---
## Statement

Let $X$ be [Čech complete](../properties/cech-complete.md) with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Then $f^2=\mathrm{id}$ for every homeomorphism $f$ of $X$.

## Proof

Each orbit is a [topological group](cech-complete-abelian-orbit-groups.md).
It is homogeneous with commuting homeomorphisms, so it is
[uniquely homogeneous](homogeneous-abelian-homeo-implies-uniquely-homogeneous.md).
Every homeomorphism of $X$ preserves each orbit. Its restriction
[squares to the identity](uniquely-homogeneous-group-involutions.md)
there and hence its square fixes every point of $X$.
$\blacksquare$

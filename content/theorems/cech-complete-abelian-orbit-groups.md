---
name: 'Topological groups on open orbits of a Čech-complete space'
kind: general
concerns:
  properties: [cech-complete, abelian-homeomorphism-group, open-orbits, pointwise-countable-type, admits-topological-group-structure]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.group_orbit
---
## Statement

Let $X$ be [Čech complete](../properties/cech-complete.md) with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Every orbit [admits a topological group structure](../properties/admits-topological-group-structure.md)
and has [pointwise countable type](../properties/pointwise-countable-type.md).

## Proof

An orbit $O$ is closed, since its complement is a union of open orbits.
Thus $O$ is Čech complete. It is homogeneous by restriction of
homeomorphisms, and its homeomorphisms commute because they extend
to $X$ by the identity on the complement. The
[homogeneous case](cech-complete-homogeneous-abelian-admits-group.md)
gives a compatible group structure. Čech completeness also gives
[countable type](cech-complete-implies-countable-type.md), hence
[pointwise countable type](countable-type-implies-pointwise-countable-type.md).
$\blacksquare$

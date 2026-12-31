---
name: 'Sequential division on open homeomorphism orbits'
kind: general
concerns:
  properties: [open-orbits, abelian-homeomorphism-group, cech-complete, countably-compact, baire, t2]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.CechOrCountablyCompactBaire.orbit_group
---
## Statement

Suppose $X$ has [open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Assume that $X$ is [Čech complete](../properties/cech-complete.md),
or that it is [countably compact](../properties/countably-compact.md),
[Baire](../properties/baire.md) and [Hausdorff](../properties/t2.md).
Each orbit admits a group operation with separately continuous
multiplication and sequentially continuous division.

## Proof

Every orbit $O$ is closed since its complement is a union of open
orbits. It is homogeneous by restricting homeomorphisms of $X$.
Conversely, each homeomorphism of $O$ extends by the identity off
$O$, so the homeomorphism group of $O$ is abelian.
Use [evaluation at a point](abelian-homeomorphisms-separate-multiplication.md)
to give $O$ a group structure with separately continuous multiplication.

Čech completeness and countable compactness pass to closed subspaces,
the Baire property passes to open subspaces, and Hausdorffness is
hereditary. Thus on $O$ division is
[continuous in the Čech-complete case](cech-complete-semitopological-continuity.md)
and [sequentially continuous in the countably compact case](countably-compact-baire-sequential-division.md).
$\blacksquare$

---
name: 'Finiteness from topological group structures on open orbits'
kind: general
concerns:
  properties: [regular, pseudocompact, abelian-homeomorphism-group, open-orbits, admits-topological-group-structure, finite]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.finite_of_orbit_groups
---
## Statement

Suppose $X$ is [regular](../properties/regular.md) and
[pseudocompact](../properties/pseudocompact.md) with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [open orbits](../properties/open-orbits.md).
If every orbit [admits a topological group structure](../properties/admits-topological-group-structure.md),
then $X$ is [finite](../properties/finite.md).

## Proof

There are [finitely many orbits](pseudocompact-open-orbits-implies-finitely-many-orbits.md).
Each orbit $O$ is clopen, so collapsing its complement to a point
of $O$ is a continuous retraction. Thus $O$ is pseudocompact.
Homeomorphisms of $O$ extend by the identity, so they commute.
Homogeneity of the orbit then gives
[unique homogeneity](homogeneous-abelian-homeo-implies-uniquely-homogeneous.md).

If $O$ fails to be $T_0$, unique homogeneity forces
[fewer than three points](uniquely-homogeneous-not-t0-implies-not-at-least-three-points.md).
Otherwise the orbit is Hausdorff by regularity. The
[pseudocompact group theorem](pseudocompact-unique-group-discrete.md)
makes it discrete, hence [finite](discrete-uniquely-homogeneous-implies-finite.md).
Thus every orbit is finite.
$\blacksquare$

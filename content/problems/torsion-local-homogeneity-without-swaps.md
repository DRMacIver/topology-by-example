---
name: Strong local homogeneity and periodic homeomorphisms
origin: here
status: solved-here
settled_by: Adjoining an isolated point to an infinite strongly locally homogeneous Boolean group with periodic homeomorphisms gives an example.
literature_search: 'We found restrictions in the homeomorphism group catalogue but no resolution in our limited search for results about periodic homeomorphisms and strong local homogeneity.'
studies: [homeomorphism-groups]
properties: [t0, strongly-locally-homogeneous, torsion-homeomorphism-group, bihomogeneous, finite]
combinations: [[strongly-locally-homogeneous, torsion-homeomorphism-group, ~finite]]
notes: [notes/homeomorphism-groups-study/research.md, notes/homeomorphism-groups-study/obstructions.md]
lean:
  - declaration: TopologyByExample.HomeoGroups.exists_slh_torsion_not_bihomogeneous_iff
    statement: Among strongly locally homogeneous T₀ spaces with periodic homeomorphisms, a space failing bihomogeneity exists if and only if an infinite space exists.
---
## Statement

Is there a [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
$T_0$ space in which [every homeomorphism has finite order](../properties/torsion-homeomorphism-group.md)
but some two points cannot be interchanged by a homeomorphism?

## Answer

Yes. There is an infinite Hausdorff Boolean topological group $G$ that
is strongly locally homogeneous and whose homeomorphisms all have finite
order. Translations act transitively, so an isolated point would make
$G$ discrete. An infinite discrete space admits a permutation of infinite
order. Thus $G$ has no isolated points.

Adjoin a single isolated point by a disjoint sum. Every homeomorphism
fixes that point and restricts to a periodic homeomorphism of $G$.
The local motions on $G$ extend by the identity, and the new point
cannot be interchanged with any point of $G$.

## Restrictions

The orbits are open, so the space must be
[$R_0$](../theorems/open-orbits-torsion-implies-r0.md) and hence $T_1$.
If it were homogeneous it would be
[bihomogeneous](../theorems/homogeneous-slh-torsion-implies-bihomogeneous.md).
The two points must therefore be sought in a space with more than one orbit.

A finite $T_1$ space is discrete and allows every transposition. Hence the
space would be infinite, which also rules out the
[first-countable Hausdorff case](../theorems/first-countable-t2-slh-torsion-implies-finite.md).

## An equivalent question

It suffices to ask for an **infinite** strongly locally homogeneous
$T_0$ space with all homeomorphisms periodic. Indeed, such a space cannot
be discrete, since shifting a countably infinite subset indexed by the
integers would give a homeomorphism of infinite order. Choose the orbit of
a nonisolated point. It is clopen, has no isolated points and
[inherits strong local homogeneity](../theorems/open-subspace-strongly-locally-homogeneous.md).
Its homeomorphisms extend by the identity and so are periodic. Adjoin one
isolated point by a disjoint sum. This preserves strong local homogeneity
and every homeomorphism fixes the new point, so is still periodic and
cannot interchange that point with an old one.

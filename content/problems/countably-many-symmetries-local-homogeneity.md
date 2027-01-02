---
name: Strong local homogeneity with countably infinitely many homeomorphisms
origin: here
status: solved-here
settled_by: 'Countable spaces carrying almost disjoint motions are strongly locally homogeneous and can have countably infinite homeomorphism groups.'
literature_search: 'We checked the homeomorphism group problem catalogue and the monograph bibliography without finding a resolution, but have not made a systematic literature search.'
studies: [homeomorphism-groups]
properties: [t0, strongly-locally-homogeneous, countable-homeomorphism-group, finite-homeomorphism-group]
combinations: [[strongly-locally-homogeneous, countable-homeomorphism-group, ~finite-homeomorphism-group]]
notes: [notes/homeomorphism-groups-study/research.md, notes/homeomorphism-groups-study/obstructions.md]
---
## Statement

Can a [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$T_0$ space](../properties/t0.md) have countably infinitely many homeomorphisms?

## Answer

Yes. Topologies built from
[almost disjoint motions](../families/almost-disjoint-motion-spaces/index.md) give such spaces.
One of them is
[compact with a countable homeomorphism group](../spaces/almost-disjoint-motions-countable-free-compact/index.md).

The restrictions below explain why no example can be Hausdorff.

## Restrictions on any example

The orbits are open by strong local homogeneity and hence
[finite in number](../theorems/countable-homeo-open-orbits-implies-finitely-many-orbits.md).
Each orbit is countable, so the whole space is countable. It is
[$R_0$](../theorems/countable-slh-countable-homeo-implies-r0.md) and therefore
$T_1$. If it were Hausdorff it would be
[finite](../theorems/countable-t2-slh-countable-homeo-implies-finite.md),
contrary to the size of the group.

In an infinite example, two distinct points without disjoint neighbourhoods thus give an
[open and closed hyperconnected component](../theorems/strong-local-separation-component.md).
This component is infinite since every finite $T_1$ space is discrete.
It inherits [strong local homogeneity](../theorems/open-subspace-strongly-locally-homogeneous.md).
Every homeomorphism of the component extends by the identity off it, so
there are at most countably many. Its orbits are open, hence there is
only one by connectedness. Transitivity on an infinite set requires
infinitely many homeomorphisms. Thus every example contains a countably
infinite hyperconnected $T_1$ space with the same two properties.

Even this reduction forces an uncountable $\pi$-weight. A countable
$\pi$-base would allow a [diagonal construction](../theorems/hyperconnected-countable-pi-weight-slh-countable-homeo-implies-finite.md)
of a homeomorphism different from each member of a proposed enumeration.

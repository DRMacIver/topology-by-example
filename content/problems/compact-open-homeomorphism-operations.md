---
name: When the compact-open group operations fail
origin: here
status: solved-here
settled_by: 'Transversal graphs with infinite rows, a one-point compactification of such a graph and the integers with dihedral closed sets answer all the questions.'
literature_search: "We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, countable-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group, compact-open-homeo-group, homogeneous, bihomogeneous, uniquely-homogeneous, finitely-many-orbits, open-orbits, homeomorphism-fixed-point-property, countable-dense-homogeneous, admits-topological-group-structure, t1, compact, connected, metrizable]
combinations:
  - [torsion-homeomorphism-group, ~compact-open-homeo-group, open-orbits, metrizable]
  - [torsion-homeomorphism-group, ~compact-open-homeo-group, connected, metrizable]
  - [torsion-homeomorphism-group, ~compact-open-homeo-group, ~uniquely-homogeneous, finitely-many-orbits, t1, compact, connected]
  - [torsion-homeomorphism-group, ~compact-open-homeo-group, homeomorphism-fixed-point-property, t1, compact, connected]
  - [~compact-open-homeo-group, homogeneous, ~bihomogeneous, metrizable]
  - [abelian-homeomorphism-group, ~compact-open-homeo-group, finitely-many-orbits, ~open-orbits, ~countable-dense-homogeneous, t1, compact]
  - [abelian-homeomorphism-group, ~compact-open-homeo-group, homeomorphism-fixed-point-property, t1, compact, connected]
  - [abelian-homeomorphism-group, ~compact-open-homeo-group, ~homogeneous, finitely-many-orbits, t1, compact, connected]
  - [countable-homeomorphism-group, ~torsion-homeomorphism-group, ~compact-open-homeo-group, bihomogeneous, compact]
notes: [notes/homeomorphism-groups-study/obstructions.md]
---
## Statement

Each question asks for a single space satisfying all the conditions given. Every one of them
has a positive answer.

### Periodic open orbits and the compact-open topology

Is there a $T_0$ space that has only homeomorphisms of finite order, has a homeomorphism
group that fails to be topological in the compact-open topology, has all homeomorphism
orbits open, and is metrizable?

Yes. Among the [quadratic transversal graphs](../families/quadratic-transversal-graphs/index.md)
with infinite rows,
[a separable one of characteristic two](../spaces/quadratic-graph-characteristic-two-infinite-rows-separable/index.md)
is an example. It is uniquely homogeneous, so there is only one orbit.

### Discontinuous group operations on a connected metric space with periodic symmetries

Is there a $T_0$ space that has only homeomorphisms of finite order, has a homeomorphism
group that fails to be topological in the compact-open topology, is connected, and is
metrizable?

Yes. The [quadratic transversal graphs](../families/quadratic-transversal-graphs/index.md) with
infinite rows again give examples, such as
[a separable one of characteristic two](../spaces/quadratic-graph-characteristic-two-infinite-rows-separable/index.md).
So does the space formed by
[two uniquely homogeneous graphs joined at a point](../spaces/uniquely-homogeneous-graphs-joined-at-a-point/index.md).

### Periodic actions with finitely many orbits and discontinuous group operations

Is there a $T_0$ space that has only homeomorphisms of finite order, has a homeomorphism
group that fails to be topological in the compact-open topology, is not uniquely
homogeneous, has finitely many homeomorphism orbits, is $T_1$, is compact, and is connected?

Yes. The
[one-point compactification of a uniquely homogeneous graph over the field with two elements](../spaces/one-point-compactified-boolean-graph/index.md)
is such a space. It is [$T_1$](../spaces/one-point-compactified-boolean-graph/t1.md),
[compact](../spaces/one-point-compactified-boolean-graph/compact.md) and
[connected](../spaces/one-point-compactified-boolean-graph/connected.md) and has
[finitely many orbits](../spaces/one-point-compactified-boolean-graph/finitely-many-orbits.md).
The
[group operations are not continuous](../spaces/one-point-compactified-boolean-graph/compact-open-homeo-group.md).

### Periodic maps with fixed points and discontinuous operations on a compact connected space

Is there a $T_0$ space that has only homeomorphisms of finite order, has a homeomorphism
group that fails to be topological in the compact-open topology, has the homeomorphism
fixed-point property, is $T_1$, is compact, and is connected?

Yes. The
[one-point compactification of a uniquely homogeneous graph over the field with two elements](../spaces/one-point-compactified-boolean-graph/index.md)
has
[only periodic homeomorphisms](../spaces/one-point-compactified-boolean-graph/torsion-homeomorphism-group.md),
and
[each of them has a fixed point](../spaces/one-point-compactified-boolean-graph/homeomorphism-fixed-point-property.md).

### Global homogeneity without interchanges in a metric space

Is there a $T_0$ space that has a homeomorphism group that fails to be topological in the
compact-open topology, is homogeneous, is not bihomogeneous, and is metrizable?

Yes. Some [quadratic transversal graphs](../families/quadratic-transversal-graphs/index.md) with
infinite rows are uniquely homogeneous and have homeomorphisms that do not square to the identity.
One of them is
[a separable one of odd characteristic](../spaces/quadratic-graph-odd-characteristic-infinite-rows-separable/index.md).

### Abelian actions with nonopen orbits and discontinuous group operations

Is there a $T_0$ space that has an abelian homeomorphism group, has a homeomorphism group
that fails to be topological in the compact-open topology, has finitely many homeomorphism
orbits, has a homeomorphism orbit that is not open, is not countable dense homogeneous, is
$T_1$, and is compact?

Yes. The homeomorphism group of the
[one-point compactification of a uniquely homogeneous graph over the field with two elements](../spaces/one-point-compactified-boolean-graph/index.md)
is [abelian](../spaces/one-point-compactified-boolean-graph/abelian-homeomorphism-group.md) and
[fails to be a topological group](../spaces/one-point-compactified-boolean-graph/compact-open-homeo-group.md).
The space is
[not countable dense homogeneous](../spaces/one-point-compactified-boolean-graph/countable-dense-homogeneous.md).

### Commuting maps with fixed points and discontinuous operations on a compact connected space

Is there a $T_0$ space that has an abelian homeomorphism group, has a homeomorphism group
that fails to be topological in the compact-open topology, has the homeomorphism fixed-point
property, is $T_1$, is compact, and is connected?

Yes. The
[one-point compactification of a uniquely homogeneous graph over the field with two elements](../spaces/one-point-compactified-boolean-graph/index.md)
has an
[abelian homeomorphism group](../spaces/one-point-compactified-boolean-graph/abelian-homeomorphism-group.md),
and
[every homeomorphism has a fixed point](../spaces/one-point-compactified-boolean-graph/homeomorphism-fixed-point-property.md).

### Finitely many orbits of commuting maps with discontinuous operations on a connected compact space

Is there a $T_0$ space that has an abelian homeomorphism group, has a homeomorphism group
that fails to be topological in the compact-open topology, is not homogeneous, has finitely
many homeomorphism orbits, is $T_1$, is compact, and is connected?

Yes. The
[one-point compactification of a uniquely homogeneous graph over the field with two elements](../spaces/one-point-compactified-boolean-graph/index.md)
has an
[abelian homeomorphism group](../spaces/one-point-compactified-boolean-graph/abelian-homeomorphism-group.md)
with
[finitely many orbits](../spaces/one-point-compactified-boolean-graph/finitely-many-orbits.md).
The added point is fixed, so the space is not homogeneous.

### Countable symmetries with interchanges and discontinuous group operations

Is there a $T_0$ space that has at most countably many homeomorphisms, has a homeomorphism
of infinite order, has a homeomorphism group that fails to be topological in the
compact-open topology, is bihomogeneous, and is compact?

Yes. Consider
[the integers with dihedral closed sets](../spaces/integers-dihedral-closed-sets/index.md). Its
homeomorphisms are
[exactly the isometries of $\mathbb Z$](../spaces/integers-dihedral-closed-sets/results/homeomorphisms.md).
It is [compact](../spaces/integers-dihedral-closed-sets/compact.md) and
[bihomogeneous](../spaces/integers-dihedral-closed-sets/bihomogeneous.md), and the
[group operations are not continuous](../spaces/integers-dihedral-closed-sets/compact-open-homeo-group.md).

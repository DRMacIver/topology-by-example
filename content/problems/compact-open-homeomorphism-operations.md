---
name: When the compact-open group operations fail
origin: here
status: open
literature_search: "We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, countable-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group, compact-open-homeo-group, homogeneous, bihomogeneous, uniquely-homogeneous, finitely-many-orbits, open-orbits, homeomorphism-fixed-point-property, countable-dense-homogeneous, admits-topological-group-structure, t1, compact, connected, metrizable]
combinations:
  - [abelian-homeomorphism-group, ~compact-open-homeo-group, metrizable]
  - [torsion-homeomorphism-group, ~compact-open-homeo-group, open-orbits, metrizable]
  - [torsion-homeomorphism-group, ~compact-open-homeo-group, connected, metrizable]
  - [torsion-homeomorphism-group, ~compact-open-homeo-group, ~uniquely-homogeneous, finitely-many-orbits, t1, compact, connected]
  - [countable-homeomorphism-group, ~compact-open-homeo-group, metrizable]
  - [torsion-homeomorphism-group, ~compact-open-homeo-group, homeomorphism-fixed-point-property, t1, compact, connected]
  - [~compact-open-homeo-group, homogeneous, ~bihomogeneous, metrizable]
  - [torsion-homeomorphism-group, ~compact-open-homeo-group, admits-topological-group-structure]
  - [abelian-homeomorphism-group, ~compact-open-homeo-group, finitely-many-orbits, ~open-orbits, ~countable-dense-homogeneous, t1, compact]
  - [abelian-homeomorphism-group, ~compact-open-homeo-group, homeomorphism-fixed-point-property, t1, compact, connected]
  - [abelian-homeomorphism-group, ~compact-open-homeo-group, ~homogeneous, finitely-many-orbits, t1, compact, connected]
  - [countable-homeomorphism-group, ~torsion-homeomorphism-group, ~compact-open-homeo-group, bihomogeneous, compact]
notes: [notes/homeomorphism-groups-study/obstructions.md]
---
## Statement

Each question asks for a single space satisfying all the conditions given.

### Abelian symmetries and a discontinuous group operation in a metric space

Is there a $T_0$ space that has an abelian homeomorphism group, has a homeomorphism group
that fails to be topological in the compact-open topology, and is metrizable?

A possible construction uses triples of rigid components indexed by the integers. A shift of
the index would have infinite order. Instead one can try to couple rotations of order three
so that a sequence converges to the identity in only one direction. The main issue is
controlling all the permutations of the components.

### Periodic open orbits and the compact-open topology

Is there a $T_0$ space that has only homeomorphisms of finite order, has a homeomorphism
group that fails to be topological in the compact-open topology, has all homeomorphism
orbits open, and is metrizable?

An abelian group of exponent two would have continuous inversion, but continuity of
composition would still require proof. One route is to prescribe discontinuous dependence on
the parameter of a family of shears while keeping each shear continuous.

### Discontinuous group operations on a connected metric space with periodic symmetries

Is there a $T_0$ space that has only homeomorphisms of finite order, has a homeomorphism
group that fails to be topological in the compact-open topology, is connected, and is
metrizable?

In the example built from a sequence of compact pieces, the pieces are clopen. Joining them
at a common point can make previously escaping sets compact. A different approach is to
prescribe a group of periodic shears on a connected metric space and check continuity of
composition against compact subsets.

### Periodic actions with finitely many orbits and discontinuous group operations

Is there a $T_0$ space that has only homeomorphisms of finite order, has a homeomorphism
group that fails to be topological in the compact-open topology, is not uniquely
homogeneous, has finitely many homeomorphism orbits, is $T_1$, is compact, and is connected?

In the Hausdorff case compactness would ensure continuity of the group operations. A coarser
topology specified by lines in a projective plane might keep the group periodic after extra
curves are marked. Compact tests on whole lines, however, can force continuity again.

### Countably many metric symmetries with discontinuous group operations

Is there a $T_0$ space that has at most countably many homeomorphisms, has a homeomorphism
group that fails to be topological in the compact-open topology, and is metrizable?

Consider a family of directed triangles made from rigid pieces, accumulating asymmetrically
at a single point. The proposed mechanism is that only finitely supported rotations are
continuous and that rotations far out approach the identity while their inverses do not.
Both support and convergence require estimates at the extra point.

### Periodic maps with fixed points and discontinuous operations on a compact connected space

Is there a $T_0$ space that has only homeomorphisms of finite order, has a homeomorphism
group that fails to be topological in the compact-open topology, has the homeomorphism
fixed-point property, is $T_1$, is compact, and is connected?

Compact Hausdorff spaces have continuous group operations. Adding a distinguished point to a
noncompact periodic action suggests a fixed point in a compact non-Hausdorff space. The
topology at that point must preserve connectedness and must leave sufficiently few compact
tests for discontinuity.

### Global homogeneity without interchanges in a metric space

Is there a $T_0$ space that has a homeomorphism group that fails to be topological in the
compact-open topology, is homogeneous, is not bihomogeneous, and is metrizable?

An ordinary topological group has interchanges by inversion and translation. A nonabelian
simply transitive action would evade that argument if the topology supported only one side
of the translations. The compact-open operations must fail as well.

### A group topology on the space but discontinuity on its homeomorphisms

Is there a $T_0$ space that has only homeomorphisms of finite order, has a homeomorphism
group that fails to be topological in the compact-open topology, and admits a compatible
topological group structure?

In a Boolean group whose only homeomorphisms are translations, evaluation at zero recovers
the translation parameter and the compact-open group operations are continuous. A candidate
needs further periodic motions, such as a family of shears with poorly controlled
composition.

### Abelian actions with nonopen orbits and discontinuous group operations

Is there a $T_0$ space that has an abelian homeomorphism group, has a homeomorphism group
that fails to be topological in the compact-open topology, has finitely many homeomorphism
orbits, has a homeomorphism orbit that is not open, is not countable dense homogeneous, is
$T_1$, and is compact?

In an abelian action with finitely many orbits, a homeomorphism is determined by its values
on a finite transversal. One must still control compact-open neighbourhoods away from those
representatives. Compact Hausdorff models are excluded.

### Commuting maps with fixed points and discontinuous operations on a compact connected space

Is there a $T_0$ space that has an abelian homeomorphism group, has a homeomorphism group
that fails to be topological in the compact-open topology, has the homeomorphism fixed-point
property, is $T_1$, is compact, and is connected?

One could compactify a space with a discontinuous operation by a single distinguished point.
The point supplies a common fixed point but the compactification must preserve the failure
of continuity. In particular a Hausdorff compactification cannot work.

### Finitely many orbits of commuting maps with discontinuous operations on a connected compact space

Is there a $T_0$ space that has an abelian homeomorphism group, has a homeomorphism group
that fails to be topological in the compact-open topology, is not homogeneous, has finitely
many homeomorphism orbits, is $T_1$, is compact, and is connected?

A finite partition into several closed orbits would disconnect the space. Thus some orbit
must accumulate on another. Each stabiliser in an abelian action fixes its orbit pointwise.
Without Hausdorff separation there is no immediate extension to its closure.

### Countable symmetries with interchanges and discontinuous group operations

Is there a $T_0$ space that has at most countably many homeomorphisms, has a homeomorphism
of infinite order, has a homeomorphism group that fails to be topological in the
compact-open topology, is bihomogeneous, and is compact?

Interchanges imply homogeneity. Countability then forces the compact space itself to be
countable. A compact Hausdorff example would have continuous group operations. In a cofinite
model arbitrary permutations would make the group too large.

---
name: Spaces with only periodic homeomorphisms
origin: here
status: open
literature_search: "We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, countable-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group, compact-open-homeo-group, homogeneous, uniquely-homogeneous, finitely-many-orbits, open-orbits, homeomorphism-fixed-point-property, strongly-locally-homogeneous, countable-dense-homogeneous, admits-topological-group-structure, t1, t2, compact, connected, metrizable]
combinations:
  - [~countable-homeomorphism-group, torsion-homeomorphism-group, ~uniquely-homogeneous, open-orbits, connected]
  - [torsion-homeomorphism-group, ~uniquely-homogeneous, open-orbits, compact, connected]
  - [~countable-homeomorphism-group, torsion-homeomorphism-group, finitely-many-orbits, homeomorphism-fixed-point-property, t1, ~compact, connected]
  - [torsion-homeomorphism-group, finitely-many-orbits, ~strongly-locally-homogeneous, t2, compact]
  - [~countable-homeomorphism-group, torsion-homeomorphism-group, homogeneous, ~admits-topological-group-structure, metrizable]
  - [~countable-homeomorphism-group, torsion-homeomorphism-group, open-orbits, countable-dense-homogeneous, metrizable]
  - [~countable-homeomorphism-group, torsion-homeomorphism-group, ~homogeneous, finitely-many-orbits, t2, connected]
  - [torsion-homeomorphism-group, finitely-many-orbits, homeomorphism-fixed-point-property, countable-dense-homogeneous, ~compact, connected]
  - [torsion-homeomorphism-group, finitely-many-orbits, ~open-orbits, metrizable]
  - [~abelian-homeomorphism-group, torsion-homeomorphism-group, compact-open-homeo-group, ~uniquely-homogeneous, finitely-many-orbits, countable-dense-homogeneous, t1, ~compact, connected]
  - [torsion-homeomorphism-group, countable-dense-homogeneous, admits-topological-group-structure, ~metrizable]
  - [torsion-homeomorphism-group, ~finitely-many-orbits, open-orbits, metrizable]
  - [~abelian-homeomorphism-group, torsion-homeomorphism-group, compact-open-homeo-group, uniquely-homogeneous, countable-dense-homogeneous, t2]
notes: [notes/homeomorphism-groups-study/obstructions.md]
---
## Statement

Each question asks for a single space satisfying all the conditions given.

### Periodic transitive actions with a nontrivial stabiliser

Is there a $T_0$ space that has uncountably many homeomorphisms, has only homeomorphisms of
finite order, is not uniquely homogeneous, has all homeomorphism orbits open, and is
connected?

Connectedness and openness of the orbits force transitivity. Boolean translations alone act
sharply transitively. One approach is to preserve a group of shears as well, choosing the
underlying subgroup so that no further homeomorphisms survive. Controlling arbitrary
homeomorphisms is the essential step.

### A compact connected space with a periodic transitive action and a nontrivial stabiliser

Is there a $T_0$ space that has only homeomorphisms of finite order, is not uniquely
homogeneous, has all homeomorphism orbits open, is compact, and is connected?

Consider the projective plane over an algebraic closure of a finite field. Each projective
matrix is defined over a finite field. A topology specifying lines as closed sets would
still allow field automorphisms of infinite order. One could try to distinguish suitably
chosen cubic curves as well to exclude them.

### Uncountably many periodic symmetries with fixed points and finitely many orbits

Is there a $T_0$ space that has uncountably many homeomorphisms, has only homeomorphisms of
finite order, has finitely many homeomorphism orbits, has the homeomorphism fixed-point
property, is $T_1$, is noncompact, and is connected?

A linear transformation over a finite field moving only a finite block of coordinates fixes
every line in a complementary block. The group of such transformations is periodic. The
problem with prescribing its action on projective points is to exclude maps acting on
infinitely many blocks, while keeping the space connected and noncompact.

### Compact Hausdorff spaces with periodic actions and finitely many orbits

Is there a $T_0$ space that has only homeomorphisms of finite order, has finitely many
homeomorphism orbits, is not strongly locally homogeneous, is Hausdorff, and is compact?

A periodic action on the repeated bouquet preserves the height of each arm. Compactness thus
comes at the cost of infinitely many orbits. In a finite space the Hausdorff condition would
give discreteness and strong local homogeneity.

### Periodic homogeneous metric spaces without a compatible group law

Is there a $T_0$ space that has uncountably many homeomorphisms, has only homeomorphisms of
finite order, is homogeneous, admits no compatible topological group structure, and is
metrizable?

Boolean translation examples admit a group law. One possible modification is a simply
transitive action with noncommuting elements of order four. One must rule out additional
homeomorphisms and retain metrizability.

### Periodic metric actions with open orbits and dense set matching

Is there a $T_0$ space that has uncountably many homeomorphisms, has only homeomorphisms of
finite order, has all homeomorphism orbits open, is countable dense homogeneous, and is
metrizable?

An orbit may be studied on its own since open orbits are clopen. In a separable metric
candidate, periodicity and countable dense homogeneity force discreteness. The challenge is
a nonseparable periodic action with open orbits, where dense set matching holds vacuously.

### Several orbits of an uncountable periodic group on a connected Hausdorff space

Is there a $T_0$ space that has uncountably many homeomorphisms, has only homeomorphisms of
finite order, is not homogeneous, has finitely many homeomorphism orbits, is Hausdorff, and
is connected?

A product of groups of order two acts on a bouquet by independently exchanging paired arms.
The vertex and every level in the arms remain invariant. To obtain just finitely many orbits
one needs many more motions along the arms, without permitting a map of infinite order.

### A periodic action with fixed points and finitely many orbits outside compact spaces

Is there a $T_0$ space that has only homeomorphisms of finite order, has finitely many
homeomorphism orbits, has the homeomorphism fixed-point property, is countable dense
homogeneous, is noncompact, and is connected?

When the space is separable and $T_1$, periodicity and countable dense homogeneity force
discreteness. In the nonseparable case a bouquet has the desired fixed point, but its
punctured arms carry infinitely many invariant labels.

### A periodic metric action with finitely many orbits that are not all open

Is there a $T_0$ space that has only homeomorphisms of finite order, has finitely many
homeomorphism orbits, has a homeomorphism orbit that is not open, and is metrizable?

In a finite metric space the action is transitive. A nonisolated exceptional orbit in an
infinite space could obstruct openness. Giving all other points identical isolated
neighbourhoods would allow an infinite cycle.

### Noncommuting periodic maps with finitely many orbits on a connected noncompact space

Is there a $T_0$ space that has a nonabelian homeomorphism group, has only homeomorphisms of
finite order, has a homeomorphism group that is topological in the compact-open topology, is
not uniquely homogeneous, has finitely many homeomorphism orbits, is countable dense
homogeneous, is $T_1$, is noncompact, and is connected?

Adding a finite group to a Boolean translation action is one possible source of stabilisers.
Taking an ordinary product with a finite discrete space would disconnect the example. The
extra group needs to act within the connected space and the compact-open operations must
remain continuous.

### A nonmetrizable periodic group example with dense set matching

Is there a $T_0$ space that has only homeomorphisms of finite order, is countable dense
homogeneous, admits a compatible topological group structure, and is nonmetrizable?

Any compatible group structure gives left and right translations, so the underlying group
must itself be periodic. Taking a large product of finite groups introduces infinite-order
coordinate permutations. It is necessary to constrain the full homeomorphism group, even
when the space is nonseparable.

### Infinitely many open orbits in a periodic metric action

Is there a $T_0$ space that has only homeomorphisms of finite order, has infinitely many
homeomorphism orbits, has all homeomorphism orbits open, and is metrizable?

Even two distinct clopen orbits cannot be homeomorphic, since exchanging them would put them
in the same orbit. There must be infinitely many topological types of homogeneous pieces. In
a sum construction the periods across pieces also need control to prevent a single map
having infinite order.

### Sharply transitive nonabelian periodic actions with dense set matching

Is there a $T_0$ space that has a nonabelian homeomorphism group, has only homeomorphisms of
finite order, has a homeomorphism group that is topological in the compact-open topology, is
uniquely homogeneous, is countable dense homogeneous, and is Hausdorff?

A compatible topological group structure would supply translations on both sides. Sharp
transitivity would make them agree, forcing commutativity. An alternative is a nonseparable
space carrying only the left action, with continuity of the compact-open operations proved
separately.

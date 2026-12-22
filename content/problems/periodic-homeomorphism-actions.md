---
name: Spaces with only periodic homeomorphisms
origin: here
status: open
literature_search: "We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, countable-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group, compact-open-homeo-group, homogeneous, uniquely-homogeneous, finitely-many-orbits, open-orbits, strongly-locally-homogeneous, countable-dense-homogeneous, admits-topological-group-structure, t2, compact, connected, metrizable]
combinations:
  - [torsion-homeomorphism-group, finitely-many-orbits, ~strongly-locally-homogeneous, t2, compact]
  - [~countable-homeomorphism-group, torsion-homeomorphism-group, homogeneous, ~admits-topological-group-structure, metrizable]
  - [~countable-homeomorphism-group, torsion-homeomorphism-group, open-orbits, countable-dense-homogeneous, metrizable]
  - [~countable-homeomorphism-group, torsion-homeomorphism-group, ~homogeneous, finitely-many-orbits, t2, connected]
  - [torsion-homeomorphism-group, finitely-many-orbits, ~open-orbits, metrizable]
  - [torsion-homeomorphism-group, ~finitely-many-orbits, open-orbits, metrizable]
  - [~abelian-homeomorphism-group, torsion-homeomorphism-group, compact-open-homeo-group, uniquely-homogeneous, countable-dense-homogeneous, t2]
notes: [notes/homeomorphism-groups-study/obstructions.md]
---
## Statement

Each question asks for a single space satisfying all the conditions given.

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

### A periodic metric action with finitely many orbits that are not all open

Is there a $T_0$ space that has only homeomorphisms of finite order, has finitely many
homeomorphism orbits, has a homeomorphism orbit that is not open, and is metrizable?

In a finite metric space the action is transitive. A nonisolated exceptional orbit in an
infinite space could obstruct openness. Giving all other points identical isolated
neighbourhoods would allow an infinite cycle.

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

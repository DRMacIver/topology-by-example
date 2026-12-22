---
name: Spaces with commuting homeomorphisms
origin: here
status: open
literature_search: "We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, countable-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group, homogeneous, finitely-many-orbits, open-orbits, countable-dense-homogeneous, t2, compact, connected, metrizable]
combinations:
  - [~countable-homeomorphism-group, abelian-homeomorphism-group, ~homogeneous, finitely-many-orbits, t2, connected]
  - [abelian-homeomorphism-group, ~torsion-homeomorphism-group, finitely-many-orbits, metrizable]
  - [~countable-homeomorphism-group, abelian-homeomorphism-group, finitely-many-orbits, t2, compact]
  - [abelian-homeomorphism-group, ~torsion-homeomorphism-group, open-orbits, metrizable]
  - [abelian-homeomorphism-group, ~torsion-homeomorphism-group, ~finitely-many-orbits, open-orbits, ~countable-dense-homogeneous, t2]
notes: [notes/homeomorphism-groups-study/obstructions.md]
---
## Statement

Each question asks for a single space satisfying all the conditions given.

### A connected Hausdorff space with several orbits and uncountably many commuting maps

Is there a $T_0$ space that has uncountably many homeomorphisms, has an abelian
homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, is
Hausdorff, and is connected?

Each stabiliser in an abelian action fixes its whole orbit and, by continuity, the closure
of that orbit. In particular a dense orbit would have trivial stabilisers. A disjoint union
supplies several orbits but connecting the pieces by rigid arcs usually introduces
infinitely many more.

### Commuting metric symmetries of infinite order with finitely many orbits

Is there a $T_0$ space that has an abelian homeomorphism group, has a homeomorphism of
infinite order, has finitely many homeomorphism orbits, and is metrizable?

The integers can act by shifts on a network of rigid pieces. Points with different positions
inside a rigid piece are then in different orbits. A homogeneous model instead needs a
regular abelian action containing a translation of infinite order.

### A compact Hausdorff space with finitely many orbits and uncountably many commuting maps

Is there a $T_0$ space that has uncountably many homeomorphisms, has an abelian
homeomorphism group, has finitely many homeomorphism orbits, is Hausdorff, and is compact?

An abelian transitive action would be sharply transitive. In a compact topological group
inversion is then forced to be trivial. Infinite products of two-element groups have further
symmetries, including coordinate permutations. A construction outside topological groups
must still rule out such extra maps.

### An infinite order map among commuting metric symmetries with open orbits

Is there a $T_0$ space that has an abelian homeomorphism group, has a homeomorphism of
infinite order, has all homeomorphism orbits open, and is metrizable?

The orbit of a moved point is clopen. Some orbit must support a nontrivial abelian
transitive action. If an element has finite order on each orbit these orders could still be
unbounded. Distinct clopen orbits cannot be homeomorphic, since an exchange would join them.

### An abelian action of infinite order on infinitely many open orbits

Is there a $T_0$ space that has an abelian homeomorphism group, has a homeomorphism of
infinite order, has infinitely many homeomorphism orbits, has all homeomorphism orbits open,
is not countable dense homogeneous, and is Hausdorff?

A separable model can have only countably many disjoint open orbits. Distinct clopen orbits
cannot be homeomorphic, as exchanging them would put them in the same orbit. One needs
distinct homogeneous pieces and commuting motions within each.

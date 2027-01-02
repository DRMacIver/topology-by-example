---
name: Spaces with commuting homeomorphisms
origin: here
status: open
literature_search: "We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, countable-homeomorphism-group, abelian-homeomorphism-group, finitely-many-orbits, t2, compact]
combinations:
  - [~countable-homeomorphism-group, abelian-homeomorphism-group, finitely-many-orbits, t2, compact]
notes: [notes/homeomorphism-groups-study/obstructions.md]
---
## Statement

Is there a $T_0$ space that has uncountably many homeomorphisms, has an abelian
homeomorphism group, has finitely many homeomorphism orbits, is Hausdorff, and is compact?

An abelian transitive action would be sharply transitive. In a compact topological group
inversion is then forced to be trivial. Infinite products of two-element groups have further
symmetries, including coordinate permutations. A construction outside topological groups
must still rule out such extra maps.

## Related questions with examples

Each of the following questions has a positive answer.

### A connected Hausdorff space with several orbits and uncountably many commuting maps

Is there a $T_0$ space that has uncountably many homeomorphisms, has an abelian
homeomorphism group, is not homogeneous, has finitely many homeomorphism orbits, is
Hausdorff, and is connected?

Yes. The space formed by
[two uniquely homogeneous graphs joined at a point](../spaces/uniquely-homogeneous-graphs-joined-at-a-point/index.md)
is [connected](../spaces/uniquely-homogeneous-graphs-joined-at-a-point/connected.md). Its
homeomorphism group is
[abelian](../spaces/uniquely-homogeneous-graphs-joined-at-a-point/abelian-homeomorphism-group.md)
and
[uncountable](../spaces/uniquely-homogeneous-graphs-joined-at-a-point/countable-homeomorphism-group.md),
and it has
[finitely many orbits](../spaces/uniquely-homogeneous-graphs-joined-at-a-point/finitely-many-orbits.md).

### Commuting metric symmetries of infinite order with finitely many orbits

Is there a $T_0$ space that has an abelian homeomorphism group, has a homeomorphism of
infinite order, has finitely many homeomorphism orbits, and is metrizable?

Yes. Some [quadratic transversal graphs](../families/quadratic-transversal-graphs/index.md) are
uniquely homogeneous with a commuting group of translations, for instance
[a separable one of characteristic zero with finite rows](../spaces/quadratic-graph-characteristic-zero-finite-rows-separable/index.md).

### An infinite order map among commuting metric symmetries with open orbits

Is there a $T_0$ space that has an abelian homeomorphism group, has a homeomorphism of
infinite order, has all homeomorphism orbits open, and is metrizable?

Yes. Among the [quadratic transversal graphs](../families/quadratic-transversal-graphs/index.md),
[a separable one of characteristic zero with finite rows](../spaces/quadratic-graph-characteristic-zero-finite-rows-separable/index.md)
has these properties. Having a single orbit, it has only open orbits.

### An abelian action of infinite order on infinitely many open orbits

Is there a $T_0$ space that has an abelian homeomorphism group, has a homeomorphism of
infinite order, has infinitely many homeomorphism orbits, has all homeomorphism orbits open,
is not countable dense homogeneous, and is Hausdorff?

Yes. An example is
[the sum of uniquely homogeneous graphs of all prime exponents with finite rows](../spaces/prime-graph-sum-finite-rows/index.md).
The graphs for different primes are
[clopen unions of orbits](../families/prime-graph-sums/results/homeomorphisms.md), and there are
[infinitely many orbits](../families/prime-graph-sums/values/finitely-many-orbits.md). Combining a
nontrivial translation on each graph gives
[a homeomorphism of infinite order](../families/prime-graph-sums/values/torsion-homeomorphism-group.md).

---
name: Spaces with only periodic homeomorphisms
origin: here
status: open
literature_search: "We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, torsion-homeomorphism-group, finitely-many-orbits, strongly-locally-homogeneous, t2, compact]
combinations:
  - [torsion-homeomorphism-group, finitely-many-orbits, ~strongly-locally-homogeneous, t2, compact]
notes: [notes/homeomorphism-groups-study/obstructions.md]
---
## Statement

Is there a $T_0$ space that has only homeomorphisms of finite order, has finitely many
homeomorphism orbits, is not strongly locally homogeneous, is Hausdorff, and is compact?

Such a space must be infinite, since a finite Hausdorff space is discrete and hence strongly
locally homogeneous.

## Related questions with examples

Each of the following questions has a positive answer.

### Periodic homogeneous metric spaces without a compatible group law

Is there a $T_0$ space that has uncountably many homeomorphisms, has only homeomorphisms of
finite order, is homogeneous, admits no compatible topological group structure, and is
metrizable?

Yes. Some graphs of functions are uniquely homogeneous and have only periodic homeomorphisms, but
[no compatible group law](../families/quadratic-transversal-graphs/values/not-admits-topological-group-structure.md).
One example is
[a separable quadratic transversal graph of odd characteristic with finite rows](../spaces/quadratic-graph-odd-characteristic-finite-rows-separable/index.md).

### Periodic metric actions with open orbits and dense set matching

Is there a $T_0$ space that has uncountably many homeomorphisms, has only homeomorphisms of
finite order, has all homeomorphism orbits open, is countable dense homogeneous, and is
metrizable?

Yes. Nonseparable
[quadratic transversal graphs](../families/quadratic-transversal-graphs/index.md) suffice, for
instance
[one of characteristic two with finite rows](../spaces/quadratic-graph-characteristic-two-finite-rows-nonseparable/index.md).
Since no countable set is dense, the matching condition holds vacuously.

### Several orbits of an uncountable periodic group on a connected Hausdorff space

Is there a $T_0$ space that has uncountably many homeomorphisms, has only homeomorphisms of
finite order, is not homogeneous, has finitely many homeomorphism orbits, is Hausdorff, and
is connected?

Yes. Consider
[two uniquely homogeneous graphs joined at a point](../spaces/uniquely-homogeneous-graphs-joined-at-a-point/index.md).
The joining point is fixed, and
[each homeomorphism is determined by its action on the two graphs](../spaces/uniquely-homogeneous-graphs-joined-at-a-point/results/homeomorphisms.md).
There are
[finitely many orbits](../spaces/uniquely-homogeneous-graphs-joined-at-a-point/finitely-many-orbits.md)
and
[only periodic homeomorphisms](../spaces/uniquely-homogeneous-graphs-joined-at-a-point/torsion-homeomorphism-group.md).

### A periodic metric action with finitely many orbits that are not all open

Is there a $T_0$ space that has only homeomorphisms of finite order, has finitely many
homeomorphism orbits, has a homeomorphism orbit that is not open, and is metrizable?

Yes. The space formed by
[two uniquely homogeneous graphs joined at a point](../spaces/uniquely-homogeneous-graphs-joined-at-a-point/index.md)
is [metrizable](../spaces/uniquely-homogeneous-graphs-joined-at-a-point/metrizable.md) and
[connected](../spaces/uniquely-homogeneous-graphs-joined-at-a-point/connected.md). It has
[finitely many orbits](../spaces/uniquely-homogeneous-graphs-joined-at-a-point/finitely-many-orbits.md),
among them the set consisting of the joining point, which is not open.

### Infinitely many open orbits in a periodic metric action

Is there a $T_0$ space that has only homeomorphisms of finite order, has infinitely many
homeomorphism orbits, has all homeomorphism orbits open, and is metrizable?

Yes. Take
[the sum of the uniquely homogeneous graphs with all finite numbers of reflected coordinates](../spaces/reflected-graph-sum-infinite-rows/index.md).
Its homeomorphisms are
[all periodic](../spaces/reflected-graph-sum-infinite-rows/torsion-homeomorphism-group.md), its
orbits are [open](../spaces/reflected-graph-sum-infinite-rows/open-orbits.md), and there are
[infinitely many of them](../spaces/reflected-graph-sum-infinite-rows/finitely-many-orbits.md).

### Sharply transitive nonabelian periodic actions with dense set matching

Is there a $T_0$ space that has a nonabelian homeomorphism group, has only homeomorphisms of
finite order, has a homeomorphism group that is topological in the compact-open topology, is
uniquely homogeneous, is countable dense homogeneous, and is Hausdorff?

Yes. Some [additive transversal graphs](../families/additive-transversal-graphs/index.md) formed
with a translate have these properties, for instance
[a nonseparable metrizable one of odd characteristic](../spaces/additive-graph-reflected-odd-characteristic-nonseparable/index.md).
The matching of countable dense sets holds vacuously.

---
name: Fixed points for every homeomorphism
origin: here
status: open
literature_search: "We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, countable-homeomorphism-group, torsion-homeomorphism-group, compact-open-homeo-group, homogeneous, bihomogeneous, strongly-2-homogeneous, homeomorphism-fixed-point-property, strongly-locally-homogeneous, countable-dense-homogeneous, t1, t2, compact, connected, metrizable]
combinations:
  - [homogeneous, homeomorphism-fixed-point-property, ~strongly-locally-homogeneous, countable-dense-homogeneous, t1, connected]
  - [homogeneous, homeomorphism-fixed-point-property, ~countable-dense-homogeneous, t2, ~metrizable]
  - [homogeneous, homeomorphism-fixed-point-property, ~countable-dense-homogeneous, ~connected]
  - [~torsion-homeomorphism-group, homogeneous, homeomorphism-fixed-point-property, compact, ~metrizable]
  - [torsion-homeomorphism-group, homogeneous, homeomorphism-fixed-point-property, ~connected]
  - [compact-open-homeo-group, homogeneous, homeomorphism-fixed-point-property, ~connected]
  - [~compact-open-homeo-group, homogeneous, ~bihomogeneous, homeomorphism-fixed-point-property, ~countable-dense-homogeneous]
  - [bihomogeneous, ~strongly-2-homogeneous, homeomorphism-fixed-point-property, t2, ~compact, connected]
  - [homogeneous, homeomorphism-fixed-point-property, ~connected, metrizable]
  - [countable-homeomorphism-group, ~compact-open-homeo-group, homogeneous, ~strongly-2-homogeneous, homeomorphism-fixed-point-property]
notes: [notes/homeomorphism-groups-study/obstructions.md]
---
## Statement

Each question asks for a single space satisfying all the conditions given.

### Transitivity and fixed points without strong local homogeneity

Is there a $T_0$ space that is homogeneous, has the homeomorphism fixed-point property, is
not strongly locally homogeneous, is countable dense homogeneous, is $T_1$, and is
connected?

The long line has the required fixed points but also has local motions. A different approach
is to make lines in a projective plane closed, allowing countable exceptional sets in the
description of closed sets. One must recover the projective lines from the topology and rule
out additional homeomorphisms.

### Failure of dense set matching in a nonmetrizable homogeneous Hausdorff space with fixed points

Is there a $T_0$ space that is homogeneous, has the homeomorphism fixed-point property, is
not countable dense homogeneous, is Hausdorff, and is nonmetrizable?

The pseudo-arc has the desired failure of dense set matching but is metrizable. The long
line has no countable dense subset at all. A change of weight must retain separability and
control the fixed points of every homeomorphism.

### Disconnected homogeneous spaces with fixed points and different countable dense sets

Is there a $T_0$ space that is homogeneous, has the homeomorphism fixed-point property, is
not countable dense homogeneous, and is disconnected?

Failure of dense set matching requires separability. If the components were open,
homogeneity would identify them and a fixed-point-free permutation of the components would
lift to the space. With nonopen components such a permutation need not lift continuously.

### A homeomorphism of infinite order on a nonmetrizable compact homogeneous space with fixed points

Is there a $T_0$ space that has a homeomorphism of infinite order, is homogeneous, has the
homeomorphism fixed-point property, is compact, and is nonmetrizable?

Consider the real projective plane with the points and lines as a closed subbase. A real
linear map in dimension three has a real eigenvector, and diagonal maps can have infinite
projective order. It remains to verify compactness and that every homeomorphism comes from
projective geometry.

### Disconnected homogeneous spaces with periodic maps and fixed points

Is there a $T_0$ space that has only homeomorphisms of finite order, is homogeneous, has the
homeomorphism fixed-point property, and is disconnected?

If the components are open, one may permute the mutually homeomorphic components without a
fixed point. When they are not open, infinitely many disjoint clopen exchanges are tempting,
but their union need not be continuous at accumulation points.

### Disconnected homogeneous spaces with fixed points and continuous group operations

Is there a $T_0$ space that has a homeomorphism group that is topological in the
compact-open topology, is homogeneous, has the homeomorphism fixed-point property, and is
disconnected?

A decomposition into two homeomorphic clopen pieces gives a fixed-point-free interchange.
Even a single pair of disjoint homeomorphic clopen sets gives a homeomorphism supported on
their union. Can one combine these local interchanges to remove every fixed point?

### Fixed points without interchanges or dense set matching

Is there a $T_0$ space that has a homeomorphism group that fails to be topological in the
compact-open topology, is homogeneous, is not bihomogeneous, has the homeomorphism
fixed-point property, and is not countable dense homogeneous?

A right order on the rationals obstructs interchanges and permits distinct kinds of
countable dense sets, but translations have no fixed points. Passing to long orders to
enforce fixed points can destroy separability, making dense set matching automatic.

### Interchanges without double transitivity on a connected noncompact Hausdorff space

Is there a $T_0$ space that is bihomogeneous, is not strongly $2$-homogeneous, has the
homeomorphism fixed-point property, is Hausdorff, is noncompact, and is connected?

Products of fixed point continua suggest a way to distinguish ordered pairs by their
coordinate coincidences if homeomorphisms preserve the factors. Deleting a point to obtain
noncompactness generally destroys homogeneity, and the compact fixed point argument no
longer applies.

### Disconnected homogeneous metric spaces with fixed points

Is there a $T_0$ space that is homogeneous, has the homeomorphism fixed-point property, is
disconnected, and is metrizable?

Permuting open components rules out locally connected models. The long rational ray offers a
fixed-point argument by bounded initial segments. Its uncountable cofinality is helpful
there, but it does not give a metrizable example.

### A countable transitive action with fixed points and discontinuous operations

Is there a $T_0$ space that has at most countably many homeomorphisms, has a homeomorphism
group that fails to be topological in the compact-open topology, is homogeneous, is not
strongly $2$-homogeneous, and has the homeomorphism fixed-point property?

The space would be countable by transitivity. A transitive action on a nontrivial finite set
has a derangement, by averaging the number of fixed points. A countable projective plane
suggests a way of forcing fixed points, but the topology must leave more than one orbit of
ordered distinct pairs.

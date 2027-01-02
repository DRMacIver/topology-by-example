---
name: Copies of a doubled Cantor group along the countable ordinals
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidLadder.Pts
  module: TopologyByExample.Spaces.RigidSplit.LadderVolume
forms:
  subject: the space of copies of a doubled Cantor group along the countable ordinals
---
## Definition

Let $S$ be the [Cantor group with the points of a rigid subgroup doubled](../cantor-group-with-rigid-subgroup-doubled/index.md), let $b=0^0$ be one of the two points over the zero sequence, and let $(A_n)_{n\in\mathbb N}$ be a sequence of pairwise disjoint nonempty open and closed subsets of $S\setminus\{b\}$ such that the sets $A_m^*=\{b\}\cup\bigcup_{n\ge m}A_n$ are open and closed and form a neighbourhood base at $b$. There is [such a sequence](../cantor-group-with-rigid-subgroup-doubled/results/convergent-sets.md).

Take a copy $S_\alpha$ of $S$ for each countable ordinal $\alpha$, and a further point $z_\delta$ for each countable limit ordinal $\delta>0$. For each of these $\delta$ choose a strictly increasing sequence $a_\delta(0)<a_\delta(1)<\cdots$ of ordinals with supremum $\delta$. Let $Z$ be the union of all $S_\alpha$ and all points $z_\delta$. A set $O\subseteq Z$ is open if

- $O\cap S_\alpha$ is open in $S_\alpha$ for every $\alpha$, and
- for every $z_\delta\in O$ there is an $m$ such that for all $n\ge m$ the set $O$ contains the copy of $A_n$ in $S_{a_\delta(n)}$.

The *index* of a point is $\alpha$ for the points of $S_\alpha$ and $\delta$ for $z_\delta$.

## Description

The space is [locally compact](locally-compact.md), [Hausdorff](t2.md) and [zero-dimensional](zero-dimensional.md). Each point $z_\delta$ has a neighbourhood that is homeomorphic to [the neighbourhood $A_0^*$ of $b$](results/topology.md). So $Z$ is not only homogeneous, but [strongly 2-homogeneous](strongly-2-homogeneous.md). The space is [not connected](connected.md). It has no countable dense subset, and so it is
[countable dense homogeneous](countable-dense-homogeneous.md) for a trivial reason.

The points whose index is less than a limit ordinal $\delta$ form an open set whose boundary is $\{z_\delta\}$. This leads to [fixed points of all homeomorphisms](homeomorphism-fixed-point-property.md). The sum of the [measures](results/volume.md) of the pieces in the copies $S_\alpha$ is invariant under homeomorphisms. It follows that the homeomorphism group is a
[topological group in the compact-open topology](compact-open-homeo-group.md).

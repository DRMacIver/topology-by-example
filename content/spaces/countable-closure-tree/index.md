---
name: Countable-closure tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FilterTree.ClosureWords
  module: TopologyByExample.Spaces.FilterWords.ClosureValues
forms:
  subject: the countable-closure tree
---
## Definition

The points are the finite words over the unit interval, including
the empty word. Write $C(s)$ for the words beginning with $s$,
including $s$ itself. A neighbourhood base at $s$ consists of
$$
\{s\}\cup\bigcup_{a\in[0,1]\setminus E} C(sa)
$$
where the exceptional set $E$ has countable closure in the ordinary
topology of the interval. The allowed label sets $[0,1]\setminus E$ form the
[countable-closure filter](../../theorems/countable-closure-filter-anticompact.md)
of the interval, and the space is the
[filter tree](../../theorems/filter-tree-monotonically-normal.md) of this filter.

## Description

The tree is [homogeneous on ordered pairs](strongly-2-homogeneous.md)
and [anticompact](anticompact.md). It has
[countable $\pi$-character](countable-pi-character.md), yet
[no singleton is a $G_\delta$](results/no-gdelta-points.md).
The tree is [monotonically normal](monotonically-normal.md), hence
completely regular and Hausdorff. Since the exceptional sets are countable,
it is also [Lindelöf](../../theorems/filter-tree-lindelof.md), so it is
[realcompact](../../theorems/completely-regular-t0-lindelof-implies-realcompact.md).

The [Pytkeev property](pytkeev.md) holds while
[countable fan tightness](countable-fan-tightness.md) fails.
The [winning strategy in the Rothberger game](strategically-rothberger.md),
which uses the full history, contrasts with
the [failure of 2-Markov Menger](2-markov-menger.md), even though
the latter game allows finite choices.

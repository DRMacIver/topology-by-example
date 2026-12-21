---
name: Unordered Hilbert cube pairs with points for countable subsets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AnchoredPairs.nonempty}
lean:
  type: TopologyByExample.AnchoredPairs.Space
  module: TopologyByExample.Spaces.AnchoredPairs
forms:
  subject: the extension of the unordered Hilbert cube pairs by points for countable subsets
---
## Definition

Let $X$ be the space of [unordered pairs of distinct points of the Hilbert cube](../hilbert-cube-pairs/index.md).
Fix $o\in X$. Adjoin a point $p_D$ for each countable subset $D$ of $X$,
including the empty set. Write $Y$ for the resulting space.

A set $U\subseteq Y$ is open if $T=U\cap X$ is open in $X$ and
each $p_D\in U$ satisfies the following conditions.

* $o\in T$.
* The closure in $X$ of $D\setminus T$ is countable.
* $p_E\in U$ for every $E\subseteq D$.

Write $r:Y\to X$ for the map fixing $X$ and sending all added points to $o$.

## Description

The space $X$ is [second countable](../hilbert-cube-pairs/second-countable.md),
[locally compact](../hilbert-cube-pairs/locally-compact.md) and
[Hausdorff](../hilbert-cube-pairs/t2.md), hence
[regular](../../theorems/t2-weakly-locally-compact-implies-regular.md)
and [metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md).

One member of any [countable open cover](countably-metacompact.md) of
$Y$ contains all the added points. For a finite cover this gives an
[open shrinking of multiplicity at most two](dim-at-most-one.md).
Each point has a [simply connected neighbourhood](weakly-locally-simply-connected.md).
The space is [aspherical](aspherical.md), yet its fundamental group at
$o$ [contains an element of order two](torsion-free-fundamental-group.md).

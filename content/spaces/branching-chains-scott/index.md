---
name: Branching chains in the Scott topology
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchingChains.Point
  module: TopologyByExample.Spaces.General.Bundle06
forms:
  subject: the space of branching chains
---
## Definition

For each finite set $s\subseteq\mathbb N$ take an increasing chain
of points $x_{s,0}<x_{s,1}<\cdots$ and a maximal point $t_s$ called
its *tip*. The chain points lie below their own tip. In addition,
$$
x_{s,n}\le t_{s\cup\{k\}}\qquad(k\ge n).
$$
There are no other comparabilities between distinct points. These
rules are transitive because moving down a chain only increases the
set of tips above a point.

Use the [Scott topology](scott.md). An upper set is open exactly
when it contains a tail of every chain whose tip it contains.
In particular, an open set containing $t_s$ contains all but
finitely many of the tips $t_{s\cup\{k\}}$.

## Description

The space is [countable](countable.md), [sober](sober.md) and
[coherent](coherent.md), yet [not Baire](baire.md). The tips form
a [Hausdorff subspace](results/separating-tips.md) without isolated
points. The chain points force any nonempty open set to meet
infinitely many chains. In contrast, a [compact set](compact.md)
meets only finitely many chains away from their tips.
Even [core-compactness](core-compact.md) fails.

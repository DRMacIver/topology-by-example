---
name: Ladder tree with countable exceptional sets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: inferInstance}
  - {condition: nontrivial, status: lean, lean: inferInstance}
lean:
  type: TopologyByExample.CountableLadderTree.Space
  module: TopologyByExample.Spaces.CountableLadderTree
forms:
  subject: the ladder tree with countable exceptional sets
---
## Definition

The underlying set $X$ is that of the [ladder tree](../ladder-tree/index.md). For each countable limit ordinal $\delta>0$
choose a strictly increasing sequence $b_\delta\colon\mathbb N\to\delta$ with supremum $\delta$. The points are all finite
sequences of countable ordinals, called *nodes*, and all the sequences $b_\delta$, called *branches*.

For a node $t$ let $[t]$ be the set of all points of $X$ having $t$ as an initial segment, including $t$ itself. For a
countable ordinal $\alpha$ write $t\alpha$ for the extension of $t$ by the term $\alpha$. A set $U\subseteq X$ is open if
for every node $t\in U$ the inclusion $[t\alpha]\subseteq U$ holds for all but countably many $\alpha$. These sets are
closed under countable intersections and arbitrary unions.

The branches are isolated points. Every set that is open in the ladder tree is open in $X$, so the identity map from $X$
onto the ladder tree is continuous. In particular the sets $[t]$ are open and closed.

## Description

The space is a [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md) and [Lindelöf](lindelof.md)
[P-space](p-space.md). It is therefore [ω-Rothberger](../../theorems/lindelof-p-space-implies-omega-rothberger.md) and
[$k$-Rothberger](../../theorems/lindelof-p-space-implies-k-rothberger.md). The second player nevertheless has
[no winning strategy](strategically-menger.md) in the Menger game.

The space has [isolated points](has-isolated-point.md), but they are not dense, and it is [not Baire](baire.md).

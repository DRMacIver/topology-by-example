---
name: Product of the countable-exception ladder tree with its nodes
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: inferInstance}
  - {condition: nontrivial, status: lean, lean: inferInstance}
lean:
  type: TopologyByExample.CountableLadderTree.Product
  module: TopologyByExample.Spaces.CountableLadderTree
forms:
  subject: the product of the countable-exception ladder tree with its nodes
---
## Definition

Let $X$ be the [ladder tree with countable exceptional sets](../countable-ladder-tree/index.md). Its points are the finite
sequences of countable ordinals, called nodes, and one infinite sequence for each countable limit ordinal $\delta>0$. Let
$T\subseteq X$ be the subspace of all nodes. The space is the product $X\times T$.

The infinite sequences are isolated points of $X$, so $T$ is closed in $X$. For a node $t$ write $[t]$ for the set of all
points of $X$ extending $t$, including $t$ itself.

## Description

The space is a [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md) and [Lindelöf](lindelof.md)
[P-space](p-space.md), hence
[ω-Rothberger](../../theorems/lindelof-p-space-implies-omega-rothberger.md). It is
[nowhere locally compact](nowhere-locally-compact.md) and [not Baire](baire.md). The second player has
[no winning strategy](strategically-menger.md) in the Menger game.

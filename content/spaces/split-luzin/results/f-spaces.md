---
name: 'F-space subspaces are countable and discrete'
order: 6
status: lean
lean: TopologyByExample.SplitLuzin.example_fSpace
---
## Statement

Let $X$ be the [split Luzin subgroup](../index.md).
Each [F-space](../../../properties/f-space.md) subspace of $X$ is
countable and discrete.

## Proof

At each point the one-sided neighbourhoods of radius $1/n$ for
$n\ge1$, without deletions, form a countable local base modulo
countable exceptions. This remains true after restricting to any
subspace. Countable sets remain [closed](../countable-sets-closed.md).

In an F-space subspace the label map must therefore be
[locally constant](../../../theorems/f-space-countable-local-base-modulo-countable.md).
Every fibre has at most two points, so each point is isolated.
A discrete [Lindelöf](../hereditarily-lindelof.md) space is countable. $\blacksquare$

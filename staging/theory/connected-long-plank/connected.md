---
name: Connected levels in a double Jones space
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.connectedSpace
---
## Statement

Let $Y$ be a connected space, and let $H,K$ be disjoint nonempty closed
subsets of $Y$. The double Jones space obtained by alternately gluing copies
of $Y$ along $H$ and $K$ is connected.

## Proof

Consecutive copies meet, and each copy is connected. Their union is therefore
connected. Both ideal ends lie in the closure of this union, because every
neighbourhood of either end contains entire copies. Adjoining those endpoints
preserves connectedness.

For the connected long-plank corkscrew, $L\times[0,1]$ is connected and dense
in the deleted plank $P$. Thus $P$ is connected. Both gluing edges are nonempty,
so the conclusion applies.
$\blacksquare$

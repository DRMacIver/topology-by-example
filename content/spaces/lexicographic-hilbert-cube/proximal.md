---
value: false
status: lean
lean: TopologyByExample.ProximalSpace.not_lex_cube
---
Use the two points in each first-coordinate fibre with constant tails of zeros and ones, omitting the least and greatest points of the whole space. This gives a copy of the double arrow. Indeed, at a lower point only approach from the left matters, and every point strictly below its image has smaller first coordinate. The analogous assertion from the right holds at an upper point. Thus the order-preserving injection is continuous, and compactness makes it a closed embedding.

A proximal strategy restricts to a closed subspace by restricting the entourages, since any resulting limit remains in the subspace. But the double arrow is separable and not second countable, contradicting the [countable-base theorem](../../theorems/proximal-separable-implies-second-countable.md). $\blacksquare$

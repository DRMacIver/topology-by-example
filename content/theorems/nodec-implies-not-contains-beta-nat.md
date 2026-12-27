---
name: 'Nodec spaces contain no copy of $\beta\mathbb N$'
kind: implication
hypotheses: [nodec]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.NodecSpace.not_containsBetaNat
---
## Statement

A [nodec](../properties/nodec.md) space cannot
[contain a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

The [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md)
is compact but [not sequentially compact](../spaces/stone-cech-naturals/sequentially-compact.md).
Every [countably compact subspace of a nodec space](nodec-countably-compact-subsets.md)
is sequentially compact. $\blacksquare$

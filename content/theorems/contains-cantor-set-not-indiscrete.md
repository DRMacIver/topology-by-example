---
name: Cantor copies obstruct indiscreteness
kind: implication
hypotheses: [contains-cantor-set]
conclusion: ~indiscrete
status: lean
lean: TopologyByExample.ContainsCantorSet.not_indiscrete
---
## Statement

A space containing a [Cantor set](../properties/contains-cantor-set.md) is not [indiscrete](../properties/indiscrete.md).

## Proof

An indiscrete space has only indiscrete subspaces, while fixing
the first bit cuts out a nonempty proper open subset of the Cantor set. $\blacksquare$

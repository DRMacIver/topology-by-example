---
name: 'Nondegenerate indiscrete spaces are resolvable'
kind: implication
hypotheses: [indiscrete, nondegenerate]
conclusion: resolvable
status: lean
lean: TopologyByExample.ResolvableSpace.of_indiscrete
---
## Statement

A [nondegenerate](../properties/nondegenerate.md)
[indiscrete](../properties/indiscrete.md) space is
[resolvable](../properties/resolvable.md).

## Proof

Choose two distinct points. Their singleton sets are disjoint, and
each meets the only nonempty open set. $\blacksquare$

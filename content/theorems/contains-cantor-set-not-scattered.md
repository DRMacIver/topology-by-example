---
name: Cantor copies obstruct scatteredness
kind: implication
hypotheses: [contains-cantor-set]
conclusion: ~scattered
status: lean
lean: TopologyByExample.ContainsCantorSet.not_scattered
---
## Statement

A space containing a [Cantor set](../properties/contains-cantor-set.md) is not [scattered](../properties/scattered.md).

## Proof

The Cantor set is a nonempty subspace with no isolated points.
In a basic neighbourhood of a binary sequence one can change a bit
beyond the finitely many prescribed coordinates. $\blacksquare$

---
name: "Countable clopen bases"
kind: implication
hypotheses: [countably-many-clopen-sets, zero-dimensional]
conclusion: second-countable
status: lean
lean: TopologyByExample.CountablyManyClopenSets.secondCountable
---
## Statement

A [zero-dimensional](../properties/zero-dimensional.md) space with
[countably many clopen sets](../properties/countably-many-clopen-sets.md)
is [second countable](../properties/second-countable.md).

## Proof

The clopen sets form a base by zero-dimensionality, and this base
is countable by hypothesis. $\blacksquare$

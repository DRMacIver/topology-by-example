---
name: 'A discrete space with countably many clopen sets is finite'
kind: implication
hypotheses: [countably-many-clopen-sets, discrete]
conclusion: finite
status: lean
lean: TopologyByExample.CountablyManyClopenSets.finite_of_discrete
---
## Statement

A [discrete](../properties/discrete.md) space with
[countably many clopen sets](../properties/countably-many-clopen-sets.md)
is [finite](../properties/finite.md).

## Proof

The identity is locally constant, so
[its range is finite](countable-clopens-locally-constant-finite.md). $\blacksquare$

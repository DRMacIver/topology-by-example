---
name: P-spaces with countably many clopen sets
kind: implication
hypotheses: [countably-many-clopen-sets, p-space]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.CountablyManyClopenSets.functionallyCountable_of_pSpace
---
## Statement

Every [P-space](../properties/p-space.md) with
[countably many clopen sets](../properties/countably-many-clopen-sets.md)
is [functionally countable](../properties/functionally-countable.md).

## Proof

The fibres of a continuous real function are closed and $G_\delta$,
hence clopen. Thus only countably many are nonempty. $\blacksquare$

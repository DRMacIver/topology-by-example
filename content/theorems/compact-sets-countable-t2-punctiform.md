---
name: Countable compact subsets and punctiformity
kind: implication
hypotheses: [t2, compact-sets-countable]
conclusion: punctiform
status: lean
lean: TopologyByExample.CompactSetsCountable.punctiform
---
## Statement

Every [Hausdorff](../properties/t2.md) space with [only countable compact subsets](../properties/compact-sets-countable.md) is
[punctiform](../properties/punctiform.md).

## Proof

A compact connected subspace with two distinct points would admit
a continuous function to $[0,1]$ taking the values $0$ and $1$ at those
points, by normality. The image would be the entire interval by
connectedness, contradicting countability. $\blacksquare$

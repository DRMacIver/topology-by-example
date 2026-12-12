---
name: Weakly infinite-dimensional spaces are normal
kind: implication
hypotheses: [weakly-infinite-dimensional]
conclusion: normal
status: lean
lean: TopologyByExample.PolishSpaces.normalSpace_of_weaklyInfiniteDimensional
---
## Statement

Every [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md) space is [normal](../properties/normal.md).

## Proof

Given disjoint closed sets $A$ and $B$, repeat the pair $(A,B)$ at every term of the sequence. The complement of the first partition is the union of disjoint open neighbourhoods of $A$ and $B$. $\blacksquare$

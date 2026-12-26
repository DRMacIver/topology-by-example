---
name: "The local countable chain condition in open subspaces"
kind: general
concerns: {properties: [locally-ccc, countable-chain-condition]}
status: lean
lean: TopologyByExample.LocallyCCCSpace.of_openEmbedding
---
## Statement

If $X$ satisfies [the local countable chain condition](../properties/locally-ccc.md), then every open subspace of $X$
satisfies [the local countable chain condition](../properties/locally-ccc.md).

## Proof

Intersect a neighbourhood satisfying the countable chain condition
with the open subspace. This intersection is open in the neighbourhood,
so every disjoint family of nonempty open subsets of the intersection
is also such a family in the neighbourhood. $\blacksquare$

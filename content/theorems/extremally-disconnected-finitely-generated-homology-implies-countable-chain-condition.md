---
name: The countable chain condition from extremal disconnectedness and finitely generated homology
kind: implication
hypotheses: [extremally-disconnected, finitely-generated-homology]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.DegreeZeroHomology.ccc_of_fg
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
space with [finitely generated total homology](../properties/finitely-generated-homology.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

In particular $H_0(X;\mathbb Z)$ is finitely generated, so every family
of pairwise disjoint nonempty open sets is
[finite](degree-zero-disjoint-open-families.md). $\blacksquare$

---
name: Hyperconnected spaces satisfy the countable chain condition
kind: implication
hypotheses: [hyperconnected]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.countableChainCondition_of_preirreducibleSpace
cross_ids:
  pi-base: [T000313]
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space satisfies the
[countable chain condition](../properties/countable-chain-condition.md).

## Proof

Let $X$ be hyperconnected and let $\mathcal{S}$ be a family of pairwise disjoint
nonempty open subsets of $X$. Any two nonempty open sets of $X$ meet, so any two
members of $\mathcal{S}$ are equal. So $\mathcal{S}$ has at most one member and is
countable. $\blacksquare$

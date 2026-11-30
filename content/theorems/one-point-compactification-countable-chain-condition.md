---
name: A one-point compactification satisfies the countable chain condition iff the space does
kind: transfer
operator: one-point-compactification
rule: iff-all
property: countable-chain-condition
status: lean
lean: TopologyByExample.ccc_onePoint_iff
---
## Statement

$X^*$ satisfies the [countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ satisfies it.

## Proof

*If $X$ satisfies the countable chain condition.* Let $\mathcal{S}$ be a family of pairwise disjoint nonempty open subsets of $X^*$. At most one member of $\mathcal{S}$ contains $\infty$. The other members are nonempty open subsets of $X^*$ contained in $X$, so they are open in $X$, and they are pairwise disjoint; so there are countably many of them. Hence $\mathcal{S}$ is countable.

*If $X^*$ satisfies the countable chain condition.* The space $X$ is an open subspace of $X^*$, so it satisfies the countable chain condition, by the theorem that [open subspaces of spaces with the countable chain condition satisfy it](open-subspace-countable-chain-condition.md). $\blacksquare$

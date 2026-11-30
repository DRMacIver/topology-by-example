---
name: A disjoint sum satisfies the countable chain condition iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: countable-chain-condition
status: lean
lean: TopologyByExample.ccc_sum_iff
---
## Statement

$X \sqcup Y$ satisfies the [countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ and $Y$ both satisfy it.

## Proof

*If $X$ and $Y$ satisfy the countable chain condition.* Let $\mathcal{S}$ be a family of pairwise disjoint nonempty open subsets of $X \sqcup Y$. For the members $S$ of $\mathcal{S}$ that meet $X$, the sets $S \cap X$ are pairwise disjoint nonempty open subsets of $X$, so there are countably many of them. Two such members with the same trace $S \cap X$ meet, so they are equal. Hence only countably many members of $\mathcal{S}$ meet $X$, and likewise only countably many meet $Y$. Every member meets $X$ or $Y$, so $\mathcal{S}$ is countable.

*If $X \sqcup Y$ satisfies the countable chain condition.* The summands $X$ and $Y$ are open subspaces of $X \sqcup Y$, so both satisfy it, by the theorem that [open subspaces of spaces with the countable chain condition satisfy it](open-subspace-countable-chain-condition.md). $\blacksquare$

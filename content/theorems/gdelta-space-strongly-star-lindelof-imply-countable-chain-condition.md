---
name: 'Strongly star-Lindelöf $G_\delta$ spaces satisfy the countable chain condition'
kind: implication
hypotheses: [gdelta-space, strongly-star-lindelof]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.ccc
---
## Statement

Every [strongly star-Lindelöf](../properties/strongly-star-lindelof.md)
[$G_\delta$ space](../properties/gdelta-space.md) satisfies the
[countable chain condition](../properties/countable-chain-condition.md).

## Proof

Let $\mathcal U$ be a family of pairwise disjoint nonempty open
sets. Write $\bigcup\mathcal U=\bigcup_n F_n$ with each $F_n$
closed. For each $n$ add $X\setminus F_n$ to $\mathcal U$ and
choose a countable set $A_n$ whose star in this open cover is $X$.

If $U\in\mathcal U$ meets $F_n$, any point of $U\cap F_n$ belongs
to just one member of the augmented cover, namely $U$. Hence $U$
meets $A_n$. The countable set $\bigcup_n A_n$ therefore meets
every member of $\mathcal U$. Disjointness implies that
$\mathcal U$ is countable. $\blacksquare$

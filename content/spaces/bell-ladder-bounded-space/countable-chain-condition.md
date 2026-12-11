---
value: true
status: lean
lean: TopologyByExample.BellLadder.countableChainCondition
---
Let $\mathcal{U}$ be a family of pairwise disjoint nonempty open subsets of $X$. For each $U \in \mathcal{U}$ choose an open set
$V_U \subseteq K$ with $V_U \cap X = U$. By Fact 4, $X$ is dense in $K$, so for distinct $U, W \in \mathcal{U}$ the open set
$V_U \cap V_W$ meets $X$ in $U \cap W = \emptyset$ and is therefore empty. The sets $V_U$ are nonempty. Hence
$\{V_U : U \in \mathcal{U}\}$ is a family of pairwise disjoint nonempty open sets of $K$.

The space $K$ is separable by Fact 4, so it has the countable chain condition, since
[separable spaces have the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md).
Thus $\{V_U\}$ is countable, and so is $\mathcal{U}$, since $U = V_U \cap X$. $\blacksquare$

This is an instance of the fact that
[a dense subspace of a space with the countable chain condition has it](../../theorems/ccc-dense-subspace.md).

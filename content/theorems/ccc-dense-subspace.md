---
name: Dense subspaces inherit the countable chain condition
kind: general
status: lean
lean: TopologyByExample.ccc_of_isDenseInducing
---
## Statement

Every dense subspace of a space with the [countable chain condition](../properties/countable-chain-condition.md) also has the countable chain condition.

## Proof

Let $X$ be a dense subspace of a space $Y$ satisfying the countable chain condition, and let $\mathcal{U}$ be a pairwise disjoint family of nonempty open subsets of $X$. For each $U \in \mathcal{U}$, choose an open set $V_U \subseteq Y$ with $V_U \cap X = U$. Each $V_U$ is nonempty (since it contains $U$). If $U, W \in \mathcal{U}$ are distinct, then $V_U \cap V_W$ is an open subset of $Y$ whose intersection with the dense subspace $X$ is $U \cap W = \emptyset$, so $V_U \cap V_W = \emptyset$. Thus $\{V_U : U \in \mathcal{U}\}$ is a pairwise disjoint family of nonempty open subsets of $Y$, and is therefore countable. Because $U = V_U \cap X$ determines $U$ from $V_U$, the family $\mathcal{U}$ is countable. $\blacksquare$

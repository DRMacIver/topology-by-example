---
name: Dense subspaces inherit the countable chain condition
kind: general
status: lean
lean: TopologyByExample.ccc_of_isDenseInducing
---
## Statement

Every dense subspace of a space with the countable chain condition also has the countable chain condition.

## Proof

Let $X$ be dense in $Y$, and let $\mathcal U$ be a pairwise disjoint family of nonempty open subsets of $X$. For each $U\in\mathcal U$, choose an open $V_U\subseteq Y$ with $V_U\cap X=U$. The sets $V_U$ are nonempty. If $V_U\cap V_W$ were nonempty, this open intersection would meet $X$, contradicting disjointness of $U,W$. The $V_U$ therefore form a pairwise disjoint family, which is countable when $Y$ has the countable chain condition. Since distinct $U$ have distinct extensions, $\mathcal U$ is countable. $\blacksquare$

---
name: A compact perfectly normal product with one countable base
kind: general
status: lean
lean: TopologyByExample.SuslinCantorCone.perfectlyNormalSpace_prod
concerns:
  properties: [compact, perfectly-normal, second-countable, t2]
  operators: [product]
---
## Statement

If $X$ and $Y$ are compact Hausdorff [perfectly normal](../properties/perfectly-normal.md) spaces and $X$ is [second countable](../properties/second-countable.md), then $X \times Y$ is perfectly normal.

## Proof

In any compact [perfectly normal](perfectly-normal-iff-normal-closed-g-delta.md) space, every open set is an $F_\sigma$, and every closed set is compact, so every open set is a countable union of compact sets.

Fix a countable base $\mathcal{B}$ for $X$. For an open set $U \subseteq X \times Y$ and each $B \in \mathcal{B}$, let $V_B$ be the union of all open sets $V \subseteq Y$ satisfying $B \times V \subseteq U$. Each $V_B$ is open in $Y$, and
$$U = \bigcup_{B \in \mathcal{B}} B \times V_B.$$
For every $B \in \mathcal{B}$, both $B$ and $V_B$ are open in their respective compact perfectly normal spaces, so each is a countable union of compact sets. Because the product of two compact sets is compact, $B \times V_B$ is a countable union of compact sets. Since $\mathcal{B}$ is countable, $U$ is also a countable union of compact sets.

The product $X \times Y$ is compact and Hausdorff, hence normal, and every compact subset of $X \times Y$ is closed. Therefore every open subset of $X \times Y$ is an $F_\sigma$, so every closed subset is a $G_\delta$. Hence $X \times Y$ is [perfectly normal](perfectly-normal-iff-normal-closed-g-delta.md). $\blacksquare$

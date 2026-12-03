---
name: Closed plank quadrants
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.closedEmbedding_chart
order: 30
---
## Statement

For every $i < \omega_1$ and every $n \in \mathbb{Z}$, restricting $q_i$ to the $n$-th quadrant $P_n$ of $T_i$ gives a closed embedding of the [deleted Tychonoff plank](../../deleted-tychonoff-plank/index.md) into $X$.

## Proof

We first show that each map $q_i : T_i \to X$ is closed. Let $C \subseteq T_i$ be closed, and fix $j < \omega_1$.

- If $j = i$, then $C \subseteq q_i^{-1}(q_i(C))$. Any point in $q_i^{-1}(q_i(C)) \setminus C$ is either one of the two ends $a^-, a^+$ of $T_i$ or an ordinary representative in $T_i$ of one of the two attached points $q_i(a^-), q_i(a^+)$ (when that point happens to lie in copy $i$). Thus $q_i^{-1}(q_i(C)) \setminus C$ has at most four points.
- If $j \ne i$, then because distinct copies have disjoint sets of ordinary points in $X$, an ordinary point of $T_j$ lies in $q_j^{-1}(q_i(C))$ only if it coincides with $q_i(a^-)$ or $q_i(a^+)$. Together with the two ends of $T_j$, the preimage $q_j^{-1}(q_i(C))$ has at most four points.

In both cases, $q_j^{-1}(q_i(C))$ is the union of a closed subset of $T_j$ (either $C$ or $\emptyset$) with a finite set. Since singletons are closed in $T_j$, the preimage $q_j^{-1}(q_i(C))$ is closed in $T_j$ for every $j < \omega_1$, so $q_i(C)$ is closed in $X$ by definition of the final topology.

Now the inclusion of the $n$-th quadrant $P_n$ into $T_i$ is a [closed embedding](../../tychonoff-corkscrew/results/closed-plank.md). Composing it with $q_i$ yields a continuous closed map $P_n \to X$, which is injective because $P_n$ consists entirely of ordinary points of $T_i$ and $q_i$ is injective on the ordinary points of $T_i$. Hence the composite is a closed embedding. $\blacksquare$

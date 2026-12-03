---
name: Closed disjoint sums of plank quadrants
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.closedEmbedding_bandMap
order: 50
---
## Statement

For each integer $n \in \mathbb{Z}$, the union $B_n \subseteq X$ of the $n$-th quadrants $q_i(P_n)$ across all copies $T_i$ ($i < \omega_1$) is a closed subspace of $X$ homeomorphic to their topological disjoint sum $\bigsqcup_{i < \omega_1} P_n$.

## Proof

Let $f : \bigsqcup_{i < \omega_1} P_n \to X$ map a point $y$ in the $i$-th summand to $q_i(y)$, where $P_n$ is identified with the $n$-th quadrant of $T_i$. On each summand, $f$ is the composition of the continuous [quadrant embedding](../../tychonoff-corkscrew/results/closed-plank.md) $P_n \to T_i$ with the continuous map $q_i : T_i \to X$, so $f$ is continuous. Because distinct copies $T_i$ have disjoint sets of ordinary points in $X$ and $q_i$ is injective on the ordinary points of $T_i$, the map $f$ is injective, with image $B_n$.

To show that $f$ is closed, let $C \subseteq \bigsqcup_{i < \omega_1} P_n$ be closed, and write $C_i \subseteq P_n$ for its intersection with the $i$-th summand. For each $i < \omega_1$, the ordinary points of $T_i$ lying in $q_i^{-1}(f(C))$ are precisely the image of $C_i$ in the $n$-th quadrant of $T_i$, because $f(C)$ contains no other ordinary points from copy $i$. This image is closed in $T_i$ by the [closed quadrant embedding](../../tychonoff-corkscrew/results/closed-plank.md). Thus $q_i^{-1}(f(C))$ differs from a closed subset of $T_i$ by at most the two ends $a^-$ and $a^+$, whose singletons are closed in $T_i$. Hence $q_i^{-1}(f(C))$ is closed in $T_i$ for every $i < \omega_1$, so $f(C)$ is closed in $X$ by the final topology. Being continuous, injective, and closed, $f$ is a closed embedding onto $B_n$. $\blacksquare$

---
value: false
status: lean
lean: TopologyByExample.SolomonScattered.not_normalSpace
---
Put $J = (1/4, 1/2)$, endowed with its Euclidean topology. Let $R \subseteq X$ be the union of all middle fibres at rational coordinates $r \in J$, and let $Q \subseteq X$ be the union of all middle fibres at irrational coordinates $r \in J$. Both $R$ and $Q$ are closed in $X$: every isolated point has its singleton neighbourhood missing them, every middle point outside them has a basic neighbourhood containing no other middle point, and the apex neighbourhood $f^{-1}((1/2, 1])$ misses both. Moreover, $R$ and $Q$ are disjoint.

Suppose disjoint open sets $U, V \subseteq X$ satisfy $R \subseteq U$ and $Q \subseteq V$. By the [full-fibre neighbourhood property](results/middle-fibre-traces.md), for every rational $r \in J$ the isolated trace $U \cap (0, 1)$ contains a deleted Euclidean neighbourhood of $r$, so $r$ lies in the Euclidean closure of the Euclidean interior of $U \cap J$. Since $\mathbb{Q} \cap J$ is dense in $J$, the Euclidean interior $U_0$ of $U \cap J$ is a dense Euclidean-open subset of $J$. By the same argument applied to the irrational points of $J$, the Euclidean interior $V_0$ of $V \cap J$ is also a dense Euclidean-open subset of $J$.

The intersection $U_0 \cap V_0$ of two dense open subsets of the nonempty Euclidean interval $J$ is nonempty. Any point in $U_0 \cap V_0$ belongs to the isolated layer and lies in both $U$ and $V$, contradicting $U \cap V = \emptyset$. Thus $X$ is not normal. $\blacksquare$

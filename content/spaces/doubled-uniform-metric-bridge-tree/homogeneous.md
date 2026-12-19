---
value: false
status: lean
lean: TopologyByExample.LiphamDoubled.DoubledUniformMetricBridge.not_homogeneousSpace
---
## Proof

The points $p$ and $p'$ [have no disjoint neighbourhoods](t2.md). We show that a
point $q \in X \setminus \{p\}$ has disjoint neighbourhoods from every other
point $y$.

Since $X$ is Hausdorff, there are disjoint open sets $U \ni q$ and $W$ of $X$,
with $p \notin U$, such that $y \in W$ if $y \in X$, and $p \in W$ if $y = p'$.
If $y \in X$, then $U$ and $W$ are disjoint neighbourhoods in $Y$. If $y = p'$,
then $U$ and $(W \setminus \{p\}) \cup \{p'\}$ are.

Hence no homeomorphism of $Y$ carries $q$ to $p$. $\blacksquare$

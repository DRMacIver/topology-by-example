---
value: false
status: lean
lean: TopologyByExample.LiphamThin.MultipliedThin.not_homogeneousSpace
---
## Proof

The points $p_0$ and $p_1$ [have no disjoint neighbourhoods](t2.md). We show
that a point $q \in X \setminus \{p\}$ has disjoint neighbourhoods from every
other point $y$.

Since $X$ is Hausdorff, being [T₁](../thin-bridge-product-sigma-reals/t1.md) and
[normal](../thin-bridge-product-sigma-reals/normal.md), there are disjoint open sets $U \ni q$ and $W$ of $X$,
with $p \notin U$, such that $y \in W$ if $y \in X \setminus \{p\}$, and
$p \in W$ if $y = p_n$. Then $U$ is open in $Y$ and disjoint from the open
neighbourhood $\sigma_n(W)$ of $y$, where $n = 0$ if $y \ne p_n$ for all $n$.

Hence no homeomorphism of $Y$ carries $q$ to $p_0$. $\blacksquare$

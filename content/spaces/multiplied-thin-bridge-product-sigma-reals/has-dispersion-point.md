---
value: false
status: lean
lean: TopologyByExample.LiphamThin.MultipliedThin.not_hasDispersionPoint
---
## Proof

We show that $Y \setminus \{y\}$ has a connected subset with at least two points
for every $y \in Y$.

If $y = p_n$, a sheet $X_m$ with $m \ne n$ is such a subset. Otherwise
$y = q \in X \setminus \{p\}$. The connected space $X$
[has no dispersion point](../thin-bridge-product-sigma-reals/has-dispersion-point.md),
so $X \setminus \{q\}$ has a connected subset with more than one point. Its image under $\sigma_0$ is a
connected subset of $Y \setminus \{q\}$ with more than one point.
$\blacksquare$

---
value: false
status: lean
lean: TopologyByExample.LiphamSharp.CountableMichael.not_homogeneousSpace
---
## Proof

A point $(b,y)$ with $y\in Y\setminus P$ has the open neighbourhood $c_b(Y\setminus P)$, which is homeomorphic to a subspace of the [metrizable](../countable-metric-bridge-tree/metrizable.md) space $Y$.

On the other hand, let $b_0$ be a rational point of the Michael line, and suppose that $V$ is a metrizable open neighbourhood of $b_0$. It contains an open interval $J$ around $b_0$. The rationals of $J$ form a closed subset of the metrizable space $J$, so they are the intersection of countably many open sets $G_n$ of $J$. Each $G_n$ contains a Euclidean neighbourhood of every rational of $J$, hence a Euclidean dense open subset of $J$. By the Baire category theorem some irrational number of $J$ lies in every $G_n$, which is impossible. So no open neighbourhood of $b_0$ is metrizable. Since $B$ is a subspace of $X$ and [subspaces of metrizable spaces are metrizable](../../theorems/subspace-metrizable.md), no open neighbourhood of $b_0$ in $X$ is metrizable either. So no homeomorphism of $X$ takes $(b,y)$ to $b_0$. $\blacksquare$

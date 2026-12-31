---
value: true
status: lean
lean: instance
---
Take all finite subsets of the space and all sets obtained from
some $R_n$ by deleting finitely many points. This family is
countable since the [space is countable](countable.md).

Given a compact $K$ in an open set $U$, only finitely many rows
meet $K$ by the [compactness criterion](results/compact-subsets.md).
For each such row with $p_n\in K$, take $U\cap R_n$, which is
cofinite in $R_n$. For each remaining row take $K\cap R_n$, which
is finite by the same criterion. These finitely many sets cover
$K$ inside $U$. $\blacksquare$

In particular the space has a [σ-locally finite $k$-network](../../theorems/countable-k-network-implies-sigma-locally-finite-k-network.md).

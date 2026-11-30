---
name: The point $\infty$ and the set of indices cannot be separated
status: lean
lean: TopologyByExample.FranklinRajagopalanPoint.not_disjoint_nhds_infty_nhdsSet_range_index
order: 5
---
## Statement

There are no disjoint open sets $U \ni \infty$ and $V$ containing every index.

## Proof

Suppose there are. By the result that
[the closure of every neighbourhood of $\infty$ contains a final segment of the indices](closure-of-neighbourhood.md),
some index $\beta$ lies in $\overline{U}$, since $\tau$ has no greatest element. Then
the neighbourhood $V$ of $\beta$ meets $U$, a contradiction. $\blacksquare$

The set of indices is closed in $Z$: its complement $\{\infty\} \cup \mathbb{N}$ is open,
since it contains $N(\alpha, \emptyset)$ and every natural number is isolated.

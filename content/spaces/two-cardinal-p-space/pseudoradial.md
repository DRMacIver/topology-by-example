---
value: false
status: lean
lean: TopologyByExample.OmegaOneOmegaTwoPSpace.not_pseudo
---
The grid meets every neighbourhood of $p$, since no allowed choice of
exceptional rows or columns exhausts the corresponding index set.
Suppose a transfinite sequence $(a_i,b_i)$ in the grid converges to $p$.
For each $a\in A$ choose $i(a)$ such that $a_j\ne a$ whenever $j\ge i(a)$.
These indices are cofinal, since $i(a_j)>j$ for each $j$.
The set $\{b_{i(a)}:a\in A\}$ has cardinality at most $\aleph_1$, so its
columns can all be omitted by one neighbourhood of $p$. The sequence is
outside that neighbourhood cofinally often, a contradiction.

Thus the space fails radiality. Since only $p$ is nonisolated,
[this also rules out pseudoradiality](../../theorems/pseudoradial-one-exception.md).
$\blacksquare$

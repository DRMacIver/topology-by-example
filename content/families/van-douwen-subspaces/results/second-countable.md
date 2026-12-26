---
name: The second countable subspaces
order: 9
status: lean
lean: TopologyByExample.VanDouwen.secondCountable_iff_not_dense
---
## Statement

The subspace $S$ is second countable if and only if $S$ is not dense
in $X$.

## Proof

*Non-dense subspaces are second countable.* The closure of $S$ is
still non-dense, hence [Hausdorff](hausdorff.md). It is a countable
closed subspace of the [compact space $X$](../../../spaces/van-douwen-space/compact.md).
As a countable compact Hausdorff space, it is
[second countable](../../../theorems/countable-locally-compact-t2-implies-second-countable.md).
Restrict a countable base to $S$.

*Dense subspaces are not second countable.* A second countable space is
[first countable](../../../theorems/second-countable-implies-first-countable.md).
At any point use a decreasing countable neighbourhood base $(U_n)$.
Given infinite sets $T_n$ converging to the point, the union of the
$T_n\cap U_n$ contains all but finitely many points of each $T_n$.
It converges to the point, since outside any $U_k$ only the first
$k$ terms can contribute and each contributes finitely many points.
Thus $\alpha_3$ holds, whereas
[dense subspaces fail $\alpha_3$](../values/not-alpha-3.md). $\blacksquare$

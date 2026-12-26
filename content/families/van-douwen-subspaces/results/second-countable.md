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
[first countable](../../../theorems/second-countable-implies-first-countable.md),
so it [has $\alpha_1$](../../../theorems/first-countable-implies-alpha-1.md).
This gives [$\alpha_{1.5}$](../../../theorems/alpha-1-implies-alpha-1-5.md),
then [$\alpha_2$](../../../theorems/alpha-1-5-implies-alpha-2.md) and
[$\alpha_3$](../../../theorems/alpha-2-implies-alpha-3.md), whereas
[dense subspaces fail $\alpha_3$](../values/not-alpha-3.md). $\blacksquare$

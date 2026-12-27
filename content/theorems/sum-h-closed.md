---
name: A disjoint sum is H-closed iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: h-closed
status: lean
lean: TopologyByExample.HClosedSpace.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [H-closed](../properties/h-closed.md) if and only if both $X$ and $Y$ are H-closed.

## Proof

*From the summands to the sum.* The sum is [Hausdorff](sum-t2.md) and
[quasi-H-closed](sum-quasi-h-closed.md), hence H-closed.

*From the sum to the summands.* Both [Hausdorffness](sum-t2.md) and
[quasi-H-closedness](sum-quasi-h-closed.md) pass to each summand. $\blacksquare$

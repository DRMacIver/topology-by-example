---
name: A disjoint sum is monotonically normal iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: monotonically-normal
status: lean
lean: TopologyByExample.monotonicallyNormal_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[monotonically normal](../properties/monotonically-normal.md)
if and only if both $X$ and $Y$ are monotonically normal.

## Proof

*If $X$ and $Y$ are monotonically normal.* The sum is
[T₁](sum-t1.md). For a point $x$ and an open neighbourhood $U$
of $x$, apply the operator of the summand containing $x$ to the trace
of $U$ there. Its value is open in the sum. Two such values can meet
only when the two points lie in the same summand. The condition on
that summand then puts one point in the other's original neighbourhood.

*If $X \sqcup Y$ is monotonically normal.* Each summand is an open
subspace of the sum, and it is T₁ because
[subspaces of T₁ spaces are T₁](subspace-t1.md). Apply the operator
of the sum to open neighbourhoods in that summand and intersect its
values with the summand. This preserves the required condition on
intersections. $\blacksquare$

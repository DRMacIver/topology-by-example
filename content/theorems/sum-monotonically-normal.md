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

The disjoint sum $X\sqcup Y$ is
[monotonically normal](../properties/monotonically-normal.md)
if and only if both $X$ and $Y$ are monotonically normal.

## Proof

Suppose both summands are monotonically normal. The sum is
[$T_1$](sum-t1.md). For a point $x$ and an open neighbourhood $U$
of $x$, apply the operator in the summand containing $x$ to the trace
of $U$ there. Its value is open in the sum. Two such values can meet
only when the two points lie in the same summand. The condition on
that summand then puts one point in the other's original neighbourhood.

Conversely, each summand is an open subspace of the sum. Apply the
operator of the sum to open neighbourhoods in that summand and intersect
its values with the summand. This preserves the required condition
on intersections. The $T_1$ property passes to both summands.
$\blacksquare$

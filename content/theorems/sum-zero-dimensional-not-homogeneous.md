---
name: Sums of zero-dimensional spaces and other spaces are not homogeneous
kind: transfer
operator: sum
conditions: [arg1.nonempty]
clauses:
  - [~arg1.zero-dimensional, arg2.zero-dimensional, ~result.homogeneous]
exchange: true
status: lean
lean: TopologyByExample.not_homogeneousSpace_sum_of_zeroDimensionalSpace
lean_proof: "fun _ h ↦ by_contra fun hn ↦ TopologyByExample.not_homogeneousSpace_sum_of_zeroDimensionalSpace hn h"
---
## Statement

Let $X$ be a nonempty [zero-dimensional](../properties/zero-dimensional.md) space and $Y$ a space
that is not zero-dimensional. Then the [disjoint sum](../operators/sum.md) $X\sqcup Y$ is not
[homogeneous](../properties/homogeneous.md).

The same holds with the two summands exchanged.

## Proof

The space $X$ is open and closed in the sum. A clopen subset of $X$ is therefore clopen in the sum,
and each point of $X$ has a base of clopen neighbourhoods in $X\sqcup Y$. If the sum were
homogeneous, every point of $Y$ would also have a base of clopen neighbourhoods in $X\sqcup Y$.
Intersecting them with $Y$ would show that $Y$ is zero-dimensional.

Exchanging the two summands changes the sum only by a homeomorphism, which gives the same for the
other order. $\blacksquare$

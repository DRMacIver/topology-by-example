---
name: 'A disjoint sum is submaximal iff both summands are'
kind: transfer
operator: sum
rule: iff-all
property: submaximal
status: lean
lean: TopologyByExample.SubmaximalSpace.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ is
[submaximal](../properties/submaximal.md) if and only if both $X$ and $Y$ are.

## Proof

Each summand is a [subspace](subspace-submaximal.md) of the sum.
Conversely, a dense subset of the sum meets each open summand in a
dense subset. If both summands are submaximal, the two intersections
are open, so their union is open. $\blacksquare$

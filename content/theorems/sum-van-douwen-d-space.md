---
name: 'A sum is a D-space iff both summands are'
kind: transfer
operator: sum
rule: iff-all
property: van-douwen-d-space
status: lean
lean: TopologyByExample.vanDouwen_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is a
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
if and only if $X$ and $Y$ both are.

## Proof

Each summand is a [closed subspace](closed-subspace-van-douwen-d-space.md),
giving one direction.

Conversely, restrict a neighbourhood assignment to each summand by
intersecting each assigned set with the summand of its point.
In each summand choose a closed discrete set whose assigned
neighbourhoods cover that summand. The union of the two sets is
closed discrete in the sum and its original neighbourhoods cover it all. $\blacksquare$

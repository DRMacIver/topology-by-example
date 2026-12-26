---
name: A disjoint sum is of pointwise countable type iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: pointwise-countable-type
status: lean
lean: TopologyByExample.PointwiseCountableType.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [of pointwise countable type](../properties/pointwise-countable-type.md) if and only if both $X$ and $Y$ are of pointwise countable type.

## Proof

*From the summands to the sum.* Each point belongs to a compact
set of countable character in its summand. Such a set remains compact,
and its countable outer base still works since the summand is open.

*From the sum to the summands.* Each summand is closed, so the
[proper map theorem](pointwise-countable-type-proper-preimages.md) applies to its inclusion. $\blacksquare$

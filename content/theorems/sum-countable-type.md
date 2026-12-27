---
name: A disjoint sum is of countable type iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: countable-type
status: lean
lean: TopologyByExample.CountableTypeSpace.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [of countable type](../properties/countable-type.md) if and only if both $X$ and $Y$ are of countable type.

## Proof

*From the summands to the sum.* A compact set meets the two
clopen summands in compact sets. Enlarge each of these in its summand
to a compact set of countable character. Their union is compact and
contains the original set. The unions of pairs of members of the two
countable outer bases form a countable outer base at the union.

*From the sum to the summands.* Each summand is closed, so the
[proper map theorem](countable-type-proper-preimages.md) applies to its inclusion. $\blacksquare$

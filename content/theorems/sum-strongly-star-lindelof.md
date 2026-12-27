---
name: 'Strong star-Lindelöfness of a disjoint sum'
kind: transfer
operator: sum
rule: iff-all
property: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.PointStar.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md)
if and only if both $X$ and $Y$ are.

## Proof

*From the summands to the sum.* Restrict the open cover to each
summand. In each restriction choose a countable set with full star.
The union of these two sets is countable. Every point shares a cover
member with a chosen point in its summand.

*From the sum to the summands.* The empty selection suffices in the
empty space. Every nonempty summand is a [continuous image](point-star-continuous-images.md)
of the sum, by collapsing the other summand to one point. $\blacksquare$

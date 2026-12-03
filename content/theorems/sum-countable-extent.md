---
name: A disjoint sum has countable extent iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: countable-extent
axioms: []
status: lean
lean: TopologyByExample.countableExtent_sum_iff
---
## Statement

The disjoint sum $X \sqcup Y$ has [countable extent](../properties/countable-extent.md) if and only if both $X$ and $Y$ have countable extent.

## Proof

*If both summands have countable extent.* A closed discrete subset of $X \sqcup Y$ intersects each summand in a closed discrete subset of that summand, which is countable by hypothesis. As the union of these two intersections, the subset is countable.

*If the sum has countable extent.* Each summand is a closed subspace of $X \sqcup Y$, so it [inherits countable extent](countable-extent-closed-subspace.md). $\blacksquare$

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

The disjoint sum $X\sqcup Y$ has countable extent if and only if both $X$ and
$Y$ have countable extent.

## Proof

*If both summands have countable extent.* A closed discrete subset of the
sum meets each summand in a closed discrete subset, which is countable.
The union of the two intersections is countable.

*If the sum has countable extent.* Each summand is a closed subspace, so
[inherits countable extent](countable-extent-closed-subspace.md).
$\blacksquare$

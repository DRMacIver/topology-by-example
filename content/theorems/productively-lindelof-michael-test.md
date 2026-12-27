---
name: A Michael modification test for productive Lindelöfness
kind: general
concerns: {properties: [productively-lindelof, lindelof, t2, countable]}
status: lean
lean: TopologyByExample.ProductivelyLindelof.countable_of_closed_subsets
---
## Statement

Let $S$ be a [productively Lindelöf](../properties/productively-lindelof.md) subspace of a [Hausdorff](../properties/t2.md) space $K$.
Suppose $K\setminus S$ is [Lindelöf](../properties/lindelof.md) and every subset of $S$ closed
in $K$ is countable. Then $S$ is [countable](../properties/countable.md).

## Proof

Refine the topology of $K$ by isolating each point of $S$.
The resulting space $M$ is Lindelöf. Indeed, given an open cover,
choose countably many members covering $K\setminus S$. Their union
contains a $K$-open neighbourhood of $K\setminus S$, so the points
left uncovered form a subset of a countable closed subset of $S$
and can be covered by countably many further members.

The product $S\times M$ is Lindelöf. The set of pairs $(s,s)$,
$s\in S$, is closed as the preimage of the diagonal of $K$, and
discrete because the second coordinates are isolated. Thus this set,
and hence $S$, is countable. $\blacksquare$

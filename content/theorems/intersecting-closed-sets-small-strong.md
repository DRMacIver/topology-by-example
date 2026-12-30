---
name: Small diagonals and strong collectionwise normality when large closed sets meet
kind: general
concerns: {properties: [countable, small-diagonal, strongly-collectionwise-normal]}
status: lean
lean: TopologyByExample.ChartOrdinal.ClosedIntersection.countable_of_roots
---
## Statement

A [strongly collectionwise normal](../properties/strongly-collectionwise-normal.md)
[$T_1$](../properties/t1.md) space with a [small diagonal](../properties/small-diagonal.md)
in which any two uncountable closed sets meet must be
[countable](../properties/countable.md).

## Proof

Taking relational square roots twice and applying the
[four-step lemma](intersecting-closed-sets-diagonal.md) shows that
each neighbourhood of the diagonal contains the square of some
cocountable set. If $X$ were uncountable, take an injection
$a:\omega_1\to X$. Every neighbourhood of the diagonal contains
all but countably many of the pairs $(a(z),a(z+1))$.
No uncountable subfamily can then have closure disjoint from
the diagonal. $\blacksquare$

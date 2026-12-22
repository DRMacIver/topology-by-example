---
name: 'Factors of a product of cardinality $\aleph_1$'
kind: transfer
operator: product
clauses:
  - [~result.cardinality-aleph-one, arg1.empty-space-property, arg2.empty-space-property, arg1.countable, arg1.cardinality-aleph-one]
  - [~result.cardinality-aleph-one, arg1.empty-space-property, arg2.empty-space-property, arg2.countable, arg2.cardinality-aleph-one]
status: lean
lean: TopologyByExample.CardinalBounds.alephOne_of_prod
---
## Statement

If $X$ and $Y$ are nonempty and the [product](../operators/product.md) $X \times Y$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md), then each of $X$ and $Y$ is [countable](../properties/countable.md) or
has cardinality $\aleph_1$.

## Proof

Since $X$ and $Y$ are nonempty, both $|X|$ and $|Y|$ are at most $|X \times Y| = \aleph_1$. A cardinal less than $\aleph_1$ is
countable. $\blacksquare$

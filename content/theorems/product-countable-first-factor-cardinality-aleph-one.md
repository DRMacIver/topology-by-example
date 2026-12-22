---
name: 'A nonempty countable first factor preserves cardinality $\aleph_1$'
kind: transfer
operator: product
clauses:
  - [~arg1.countable, ~arg2.cardinality-aleph-one, arg1.empty-space-property, result.cardinality-aleph-one]
status: lean
lean: TopologyByExample.alephOne_countable_prod
---
## Statement

If $X$ is nonempty and [countable](../properties/countable.md) and $Y$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md), then $X \times Y$ has cardinality $\aleph_1$.

## Proof

The products $X \times Y$ and $Y \times X$ have the same cardinality, and [a nonempty countable second factor preserves cardinality $\aleph_1$](product-cardinality-aleph-one-countable.md). $\blacksquare$

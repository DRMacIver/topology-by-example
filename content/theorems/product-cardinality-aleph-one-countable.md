---
name: A nonempty countable second factor preserves cardinality $\aleph_1$
kind: transfer
operator: product
clauses:
  - [~arg1.cardinality-aleph-one, ~arg2.countable, arg2.empty-space-property, result.cardinality-aleph-one]
status: lean
lean: TopologyByExample.CardinalityAlephOne.prod_countable
---
## Statement

If $X$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
and $Y$ is nonempty and [countable](../properties/countable.md), then
$X \times Y$ has cardinality $\aleph_1$.

## Proof

Since $1 \leq |Y| \leq \aleph_0$, the cardinality of $X \times Y$ lies
between $\aleph_1$ and $\aleph_1 \cdot \aleph_0 = \aleph_1$. $\blacksquare$

---
name: A product with a cut point has a one-point factor
kind: transfer
operator: product
clauses:
  - [~result.has-cut-point, arg1.subsingleton, arg2.subsingleton]
status: lean
lean: TopologyByExample.subsingleton_factor_of_hasCutPoint
---
## Statement

If $X \times Y$ has a [cut point](../properties/has-cut-point.md), then
[at least one factor has at most one point](../properties/subsingleton.md).

## Proof

Suppose $(p,q)$ cuts the product. Both projections are continuous surjections,
so $X$ and $Y$ are connected. Suppose there are $a \ne p$ in $X$ and $b \ne q$
in $Y$. The row $X \times \{b\}$ and the column $\{a\} \times Y$ are connected
and meet at $(a,b)$, so their union is connected. Every row avoiding $(p,q)$
meets this column, and every column avoiding $(p,q)$ meets this row.
Together these connected sets cover the complement of $(p,q)$, making it
connected, a contradiction. $\blacksquare$

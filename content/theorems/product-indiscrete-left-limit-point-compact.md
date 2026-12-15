---
name: A product with an indiscrete first factor of at least two points is limit point compact
kind: transfer
operator: product
clauses:
  - [~arg1.indiscrete, arg1.subsingleton, result.limit-point-compact]
status: lean
lean: TopologyByExample.SatX1.subsingleton_or_limitPointCompact_prod_of_indiscreteTopology_left
lean_proof: "fun _ ↦ TopologyByExample.SatX1.subsingleton_or_limitPointCompact_prod_of_indiscreteTopology_left"
---
## Statement

If $X$ is [indiscrete](../properties/indiscrete.md) and has at least two points, then $X \times Y$ is [limit point compact](../properties/limit-point-compact.md), whatever the space $Y$.

## Proof

The statement is the [same as for an indiscrete second factor](product-indiscrete-limit-point-compact.md), with the factors exchanged. Explicitly, let $S$ be a nonempty subset of $X \times Y$, and choose $(x, y) \in S$ and $x' \in X$ with $x' \neq x$. Every neighbourhood of $(x', y)$ contains an open set $W \ni (x', y)$, and $W$ is a union of boxes $U \times V$ with $U$ open in $X$, hence $U = X$ whenever it is nonempty. So $W$ contains a box $X \times V$ with $y \in V$, and therefore $(x, y)$. Thus $(x, y)$ is a point of $S$ other than $(x', y)$ in every neighbourhood of $(x', y)$, and $(x', y)$ is an accumulation point of $S$. In particular every infinite subset has an accumulation point. $\blacksquare$

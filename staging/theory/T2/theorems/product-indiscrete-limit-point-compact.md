---
name: A product with an indiscrete second factor of at least two points is limit point compact
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, arg2.subsingleton, result.limit-point-compact]
status: lean
lean: TopologyByExample.subsingleton_or_limitPointCompact_prod_of_indiscreteTopology
lean_proof: "fun _ ↦ TopologyByExample.subsingleton_or_limitPointCompact_prod_of_indiscreteTopology"
---
## Statement

If $Y$ is [indiscrete](../properties/indiscrete.md) and has at least two points, then $X \times Y$ is [limit point compact](../properties/limit-point-compact.md), whatever the space $X$.

## Proof

We show that every nonempty subset $S$ of $X \times Y$ has an accumulation point; in particular every infinite subset has one. Choose $(x, y) \in S$ and a point $y' \in Y$ with $y' \neq y$. We show that $(x, y')$ is an accumulation point of $S$. Let $N$ be a neighbourhood of $(x, y')$. It contains an open set $W$ with $(x, y') \in W$. By [the description of the open sets of such a product](product-indiscrete-factor-open-sets.md), $W = U \times Y$ for some open $U \subseteq X$, and $x \in U$. So $(x, y) \in W \subseteq N$, and $(x, y)$ is a point of $S$ other than $(x, y')$. $\blacksquare$

The hypothesis that $Y$ has two points cannot be dropped: if $Y$ is a single point, then $X \times Y$ is homeomorphic to $X$, which need not be limit point compact. When $X$ is empty, the product is empty, and so limit point compact.

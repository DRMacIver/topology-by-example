---
name: 'Counting failures of cofinite capture in products with the unrestricted full dichotomy'
kind: general
concerns:
  properties: [full-transversal-dichotomy, indiscrete]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.unrestrictedFull_pi_iff_of_groupwise
---
## Statement

Let $X=\prod_{i\in I}X_i$ be nonempty. Write $R$ for the indices
where $X_i$ is [not indiscrete](../properties/indiscrete.md) and
$J$ for those where $X_i$ fails
[cofinite capture on every row](transversal-all-rows.md).
Assume
$$
 |R|<\mathfrak b\quad\Longrightarrow\quad |J|<\mathfrak g,
$$
where $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md)
and $\mathfrak g$ the [groupwise density number](transversal-groupwise-ideals.md).

Then $X$ satisfies the [unrestricted full dichotomy](transversal-overlap.md)
if and only if every factor satisfies it and $|R|<\mathfrak b$.

## Proof

*From the factors to the product.* Suppose every factor satisfies
the unrestricted full dichotomy and $|R|<\mathfrak b$.
At any $x\in X$, only indices in $R$ can give $x_i$ a proper
neighbourhood. Only indices in $J$ can fail cofinite capture on
every row at $x_i$. By hypothesis $|J|<\mathfrak g$. Thus the
[criterion at a point](transversal-groupwise-point.md) gives the
unrestricted full dichotomy at $x$.

*From the product to the factors and the bound.* Fix a point of
$X$ and vary just one coordinate. This embeds the corresponding
factor into $X$, so the unrestricted dichotomy
[passes to each factor](transversal-overlap-inducing.md).
The [large product theorem](transversal-grid-product.md) forces
$|R|<\mathfrak b$, since the unrestricted dichotomy includes the
[full dichotomy on disjoint rows](../properties/full-transversal-dichotomy.md).
$\blacksquare$

## When the implication is automatic

The criterion applies if only countably many factors fail cofinite
capture on every row, since
[$\aleph_0<\mathfrak g$](transversal-groupwise-ideals.md).
It also applies to every nonempty product if
$\mathfrak b\le\mathfrak g$. Indeed, every set in an indiscrete
space converges to every point, so the union of the rows witnesses
cofinite capture on every row. Hence $J\subseteq R$. $\blacksquare$

---
name: Self-maps moving the distinguished point are constant in the absence of other isolated points
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [compact, metrizable, has-isolated-point, fixed-point-property]
status: lean
lean: TopologyByExample.CocountableAt.constant_of_moves
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md), and let $p\in X$.
Suppose that no point of $X\setminus\{p\}$ is
[isolated](../properties/has-isolated-point.md) in $X$.
Every continuous self-map $f$ of the
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}_p(X)$ with $f(p)\ne p$ is constant.

## Proof

Every countable subset of $X$ missing $p$ has empty interior in $X$.
Indeed, the singletons in it are closed and nowhere dense, and $X$ is a
[Baire space](countably-compact-regular-implies-baire.md).

The map $f:X\to\mathcal{C}_p(X)$ is continuous, since the identity
into the coarsening is continuous. As $X$ is metrizable and hence sequential,
$f$ is also [continuous as a self-map of $X$](cocountable-coarsening-maps.md).

Put $q=f(p)$ and suppose $f(y)\ne q$. In $X$ choose disjoint open
neighbourhoods $U$ of $q$ and $V$ of $f(y)$, taking $U$ to miss $p$.
Then $U$ is open in the coarsening. Its inverse image contains $p$ and
is open in the coarsening, so has countable complement. Hence $f^{-1}(V)$
is countable and misses $p$. Yet it is open in $X$ and contains $y$,
a contradiction. $\blacksquare$

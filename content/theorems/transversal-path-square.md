---
name: 'One countable space with power thresholds $2$ and $\mathfrak b$'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy, alpha-4, countable, t2, frechet-urysohn, almost-discrete]
  operators: [product, countable-power]
  spaces: [word-grid-axes, word-grid-axes-square]
status: lean
lean: TopologyByExample.Alpha.Transversal.Paths.exists_square
---
## Statement

In ZFC there is a countable Hausdorff [Fréchet–Urysohn](../properties/frechet-urysohn.md)
[almost discrete](../properties/almost-discrete.md) space $Z$
failing [$\alpha_4$](../properties/alpha-4.md) such that

* $Z$ satisfies the [partial dichotomy](../properties/partial-transversal-dichotomy.md),
  but $Z\times Z$ fails it, as does $Z^I$ whenever $|I|\ge 2$.
* $Z^I$ satisfies the [full dichotomy](../properties/full-transversal-dichotomy.md)
  if and only if $|I|<\mathfrak b$, the
  [bounding number](bounding-dominating-splitting-numbers.md).
  The [unrestricted full dichotomy](transversal-overlap.md) and
  [cofinite capture on every row](transversal-all-rows.md)
  have this same threshold.

## Proof

Apply the [construction with the two axes](transversal-square-axes.md)
to the [two word grids](transversal-path-pair.md). The resulting
[union of the axes](../spaces/word-grid-axes/index.md) has the
asserted topological properties and the partial dichotomy. Its
[square fails the partial dichotomy](../spaces/word-grid-axes-square/partial-transversal-dichotomy.md)
and hence [the union fails $\alpha_4$](../spaces/word-grid-axes/alpha-4.md).
Whenever $I$ has at least two elements we can embed the square in
$Z^I$ by fixing all but two coordinates. The partial dichotomy
would [pass to this subspace](subspace-partial-transversal.md).

The product of the grids has cofinite capture on every row.
This passes to $Z$ by [inheritance under inducing maps](transversal-all-rows-inducing.md).
Each copy of $Z$ is non-indiscrete, being Hausdorff with at least
two points. The product criteria for
[cofinite capture on every row](transversal-all-rows-product.md)
and for the [full dichotomy](transversal-all-rows-full-product.md)
give the other assertions since the unrestricted full dichotomy
lies between them. $\blacksquare$

## Higher finite powers

For each integer $k\ge 2$, a
[grid with $k$ tags](transversal-cutoff-powers.md) gives first
failure of the partial dichotomy at exponent $k$, keeping the
three full thresholds at $\mathfrak b$.

---
name: 'One countable space with power thresholds $\aleph_0$ and $\mathfrak b$'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy, alpha-4, countable, t2, frechet-urysohn, almost-discrete]
  operators: [product, countable-power]
  spaces: [height-bound-grid, height-bound-grid-power]
status: lean
lean: TopologyByExample.Alpha.Transversal.Paths.exists_finite
---
## Statement

In ZFC there is a countable Hausdorff [Fréchet–Urysohn](../properties/frechet-urysohn.md)
[almost discrete](../properties/almost-discrete.md) space $Y$
failing [$\alpha_4$](../properties/alpha-4.md) such that for every
index set $I$,

* $Y^I$ satisfies the [partial dichotomy](../properties/partial-transversal-dichotomy.md)
  if and only if $I$ is finite.
* $Y^I$ satisfies the [full dichotomy](../properties/full-transversal-dichotomy.md)
  if and only if $|I|<\mathfrak b$, where $\mathfrak b$ is the
  [bounding number](bounding-dominating-splitting-numbers.md).
  This equivalence holds also for the
  [unrestricted full dichotomy](transversal-overlap.md) and for
  [cofinite capture on every row](transversal-all-rows.md).

## Proof

Take the [grid with height bounds](../spaces/height-bound-grid/index.md).
This [countable](../spaces/height-bound-grid/countably-infinite.md)
[Hausdorff](../spaces/height-bound-grid/t2.md)
[Fréchet–Urysohn](../spaces/height-bound-grid/frechet-urysohn.md)
[almost discrete](../spaces/height-bound-grid/almost-discrete.md)
space [fails $\alpha_4$](../spaces/height-bound-grid/alpha-4.md).

The [finite power theorem](transversal-path-finite.md) gives the
partial dichotomy in every finite power. The
[encoding of the two grid tests](transversal-path-power-obstruction.md)
rules it out in the countable power. If $I$ is infinite, choose a
countably infinite set of coordinates and fix every other coordinate
at the origin. This embeds the countable power in $Y^I$, so the
partial dichotomy fails by [heredity](subspace-partial-transversal.md).

The [height test](transversal-path-full.md) gives cofinite capture
on every row at the origin. At other points there are no infinite
convergent rows. Each factor is non-indiscrete since there is an
isolated point and more than one point. Apply the product criteria
for [cofinite capture on every row](transversal-all-rows-product.md)
and the [full dichotomy](transversal-all-rows-full-product.md).
The unrestricted full dichotomy lies between the two. $\blacksquare$

## The next cardinal

A different grid gives
[first failure at the first uncountable power](transversal-uncountable-powers.md)
with the same threshold for the full dichotomy.

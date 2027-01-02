---
name: 'Two countable factors with the partial dichotomy in all finite powers whose product loses it'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy, countable-k-network, alpha-4, countable, t2, frechet-urysohn, almost-discrete]
  operators: [product, countable-power]
  spaces: [finite-support-grid, height-bound-grid, word-grid-product]
status: lean
lean: TopologyByExample.Alpha.Transversal.Paths.exists_pair
---
## Statement

There are countable Hausdorff [Fréchet–Urysohn](../properties/frechet-urysohn.md)
[almost discrete](../properties/almost-discrete.md) spaces $X,Y$
with the following properties in ZFC.

* Both satisfy the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
  and fail [$\alpha_4$](../properties/alpha-4.md).
* $X$ has a [countable $k$-network](../properties/countable-k-network.md)
  and for every countable $I$ the power $X^I$ satisfies the partial
  dichotomy.
* $Y^I$ has the partial dichotomy exactly for finite $I$.
* Their product $X\times Y$ fails the partial dichotomy.
* $X$, $Y$ and $X\times Y$ all have
  [cofinite capture on every row](transversal-all-rows.md), hence
  the [full transversal dichotomy](../properties/full-transversal-dichotomy.md).

## Proof

Use the [grid tested at finite-support paths](../spaces/finite-support-grid/index.md)
and the [grid with height bounds](../spaces/height-bound-grid/index.md).
The [first](../spaces/finite-support-grid/alpha-4.md) and
[second](../spaces/height-bound-grid/alpha-4.md) grids both fail
$\alpha_4$. The first is [countable](../spaces/finite-support-grid/countably-infinite.md),
[Hausdorff](../spaces/finite-support-grid/t2.md),
[Fréchet–Urysohn](../spaces/finite-support-grid/frechet-urysohn.md)
and [almost discrete](../spaces/finite-support-grid/almost-discrete.md).
The same four facts for the second follow from
[countability of the grid](../spaces/height-bound-grid/countably-infinite.md),
[closed isolated singletons](../spaces/height-bound-grid/t2.md),
[sequences from sets accumulating at the origin](../spaces/height-bound-grid/frechet-urysohn.md)
and [convergence of an infinite fibre](../spaces/height-bound-grid/almost-discrete.md).

For the first grid the [countable $k$-network](transversal-path-network.md)
passes to [countable powers](countable-product-countable-k-networks.md),
giving [countable $cs^*$-character](countable-k-network-cs-star.md).
This gives both [cofinite capture on every row](transversal-all-rows-network.md)
and the [partial dichotomy](transversal-network-inducing.md).
The second grid has [cofinite capture on every row](transversal-path-full.md)
at its origin, and vacuously at isolated points.
The [proof of the power criterion](transversal-path-powers.md) uses
this very grid and gives the partial dichotomy exactly for the
stated powers.

Cofinite capture on every row passes to their
[binary product](transversal-all-rows-binary.md).
The [diagonal injection](../spaces/word-grid-product/partial-transversal-dichotomy.md)
there gives failure of the partial dichotomy. $\blacksquare$

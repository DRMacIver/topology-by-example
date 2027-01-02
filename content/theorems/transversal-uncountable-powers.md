---
name: 'First failure of the partial transversal dichotomy at the first uncountable power'
kind: general
concerns:
  properties: [partial-transversal-dichotomy, full-transversal-dichotomy, alpha-4, countably-infinite, t2, frechet-urysohn, almost-discrete]
  operators: [product, countable-power]
  spaces: [finite-support-grid]
status: lean
lean: TopologyByExample.Alpha.Transversal.UncountableCutoff.exists_cutoff
---
## Statement

In ZFC there is a countably infinite Hausdorff
[Fréchet–Urysohn](../properties/frechet-urysohn.md)
[almost discrete](../properties/almost-discrete.md) space $X$
that [fails $\alpha_4$](../properties/alpha-4.md), has
[cofinite capture on every row](transversal-all-rows.md) and
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

For every index set $J$ the same space $X$ satisfies the following.

* $X^J$ satisfies the partial transversal dichotomy if and only if
  $|J|<\aleph_1$.
* $X^J$ satisfies the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
  if and only if $|J|<\mathfrak b$, where $\mathfrak b$ is the
  [bounding number](bounding-dominating-splitting-numbers.md).
  The [unrestricted full dichotomy](transversal-overlap.md) and
  cofinite capture on every row each hold in $X^J$ exactly under
  the same bound $|J|<\mathfrak b$.

## Proof

Since [$\aleph_1\le\mathfrak b\le\mathfrak c$](bounding-dominating-splitting-numbers.md),
there are two cases. We obtain the full dichotomies from the same
product criteria in both.

*When $\mathfrak b=\aleph_1$.* Take the
[grid tested at finite-support paths](../spaces/finite-support-grid/index.md).
It is [countably infinite](../spaces/finite-support-grid/countably-infinite.md),
[Hausdorff](../spaces/finite-support-grid/t2.md),
[Fréchet–Urysohn](../spaces/finite-support-grid/frechet-urysohn.md)
and [almost discrete](../spaces/finite-support-grid/almost-discrete.md),
and it [fails $\alpha_4$](../spaces/finite-support-grid/alpha-4.md).

Its [countable $k$-network](transversal-path-network.md) gives
[countable $cs^*$-character](countable-k-network-cs-star.md) and hence
[cofinite capture on every row](transversal-all-rows-network.md).
Each countable power also [has a countable $k$-network](countable-product-countable-k-networks.md).
Thus $X$ and each $X^J$ with $J$ countable satisfy the
[partial dichotomy](locally-countable-k-network-implies-partial-transversal-dichotomy.md),
using the whole space as a neighbourhood of each point. For uncountable
$J$ there are at least $\mathfrak b$ factors. Each is Hausdorff with
more than one point and hence [non-indiscrete](../properties/indiscrete.md).
The [large product theorem](transversal-grid-product.md) gives
failure of the partial dichotomy.

*When $\aleph_1<\mathfrak b$.* Choose $I$ of size $\aleph_1$.
Since $\aleph_0<|I|<\mathfrak c$, we can take $X$ to be the
[grid with interleaved paths](transversal-uncountable-grid.md)
indexed by $I$. It is countably infinite, Hausdorff,
Fréchet–Urysohn and almost discrete, with origin $o$, and
fails $\alpha_4$. It has
[cofinite capture on every row](transversal-uncountable-all-rows.md).

The [finite deletions in the countable power](transversal-uncountable-countable-power.md)
give the partial dichotomy on $X^{\mathbb N}$. It
[passes to subspaces](subspace-partial-transversal.md), hence to
$X$ and $X^J$ for every countable $J$. Indeed, use one coordinate
for each member of $J$ and fix the others at $o$. This includes the
empty power. The
[diagonal in $X^I$](transversal-uncountable-diagonal.md) gives
failure there. For uncountable $J$ the same embedding argument puts
$X^I$ inside $X^J$, so the partial dichotomy fails in $X^J$.

*The full dichotomies in both cases.* Every power is nonempty and
every factor is non-indiscrete and has cofinite capture on every row.
The product criteria for [cofinite capture on every row](transversal-all-rows-product.md)
and the [full dichotomy](transversal-all-rows-full-product.md)
therefore give the bound $|J|<\mathfrak b$ for each. Cofinite
capture on every row implies the unrestricted full dichotomy by
retaining the conclusion on infinitely many rows. Restricting to
disjoint rows then gives the full dichotomy. This proves the same
bound for the unrestricted full dichotomy. $\blacksquare$

In particular, if $\aleph_1<\mathfrak b$, the power with $\aleph_1$
coordinates still has cofinite capture on every row when the partial
dichotomy first fails.

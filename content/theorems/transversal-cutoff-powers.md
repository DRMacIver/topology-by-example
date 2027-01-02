---
name: 'Prescribing the first power that fails the partial dichotomy'
kind: general
concerns:
  properties: [partial-transversal-dichotomy, full-transversal-dichotomy, alpha-4, countably-infinite, t2, frechet-urysohn, almost-discrete]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Transversal.FiniteCutoffs.exists_cutoff
---
## Statement

In ZFC, for every integer $k\ge 2$ there is a countably infinite
Hausdorff [Fréchet–Urysohn](../properties/frechet-urysohn.md)
[almost discrete](../properties/almost-discrete.md) space $X$
that [fails $\alpha_4$](../properties/alpha-4.md),
has [cofinite capture on every row](transversal-all-rows.md) and
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

For every index set $I$ the same space $X$ satisfies the following.

* $X^I$ satisfies the partial transversal dichotomy if and only if
  $|I|<k$.
* $X^I$ satisfies the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
  if and only if $|I|<\mathfrak b$, where $\mathfrak b$ is the
  [bounding number](bounding-dominating-splitting-numbers.md).
  The [unrestricted full dichotomy](transversal-overlap.md) and
  cofinite capture on every row each have this same threshold.

## Proof

*The space.* Take the [grid with $k$ tags](transversal-cutoff-grid.md).
The colours consist of one $\tau_j$ for each tag $j$ and one
$\sigma_\xi$ for each $\xi<\mathfrak b$. There are at most continuum
many colours since [$\mathfrak b\le\mathfrak c$](bounding-dominating-splitting-numbers.md),
so a [simultaneous colouring](transversal-cutoff-colouring.md)
exists. Take a [$\mathfrak b$-scale](bounding-scales.md) and add
$1$ to all its values to ensure positivity. This preserves strict
increase, eventual inequalities and unboundedness.

The grid is countably infinite, Hausdorff and Fréchet–Urysohn,
with exactly one nonisolated point $o$. It has
[cofinite capture on every row](transversal-cutoff-all-rows.md).

*Failure of $\alpha_4$.* Fix a tag $j$ and take a path $z$ of colour
$\tau_j$. For each $n$ use the countably infinite row
$$
 S_n=\{(j,z\restriction n,m):m\in\mathbb N\}.
$$
Each row converges to $o$ since the word length is fixed. By the
[convergence criterion](transversal-cutoff-grid.md), every set
converging to $o$ avoids tag $j$ in some cone at $z$. It therefore
misses all sufficiently late rows.

*The partial dichotomy below $k$.* If $|I|<k$, each tuple omits
some tag. The [finite deletions in these powers](transversal-cutoff-smaller-powers.md)
give the dichotomy at every point of $X^I$. This includes the empty
power. Since $1<k$, the first power gives the assertion for $X$.

*Failure from $k$ onwards.* With $k$ coordinates,
[using every tag on the diagonal](transversal-cutoff-diagonal.md)
defeats the partial dichotomy. Whenever $|I|\ge k$ this power
embeds in $X^I$ by fixing all remaining coordinates at $o$.
The partial dichotomy would [pass to this subspace](subspace-partial-transversal.md).

*The full conditions below $\mathfrak b$.* Each power is nonempty
and each factor has cofinite capture on every row. For
$|I|<\mathfrak b$ the [product criterion](transversal-all-rows-product.md)
gives cofinite capture on every row in $X^I$. This implies the
unrestricted full dichotomy by weakening the conclusion to
infinitely many rows. Restricting to disjoint rows gives the full
dichotomy.

*Failure from $\mathfrak b$ onwards.* Every factor is Hausdorff
with more than one point, hence [non-indiscrete](../properties/indiscrete.md).
If $|I|\ge\mathfrak b$, the [criterion for the full dichotomy](transversal-all-rows-full-product.md)
rules it out in the power, so both stronger conditions fail there
as well. $\blacksquare$

The [grid with height bounds](transversal-path-powers.md) gives
first failure of the partial dichotomy at $\aleph_0$, again with
the three full conditions holding exactly below $\mathfrak b$.

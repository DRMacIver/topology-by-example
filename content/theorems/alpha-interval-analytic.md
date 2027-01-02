---
name: 'A criterion for displaying three row ideals when the first two are analytic or coanalytic'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, frechet-urysohn]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.CofiniteScale.display_iff
---
## Statement

Let $B,H,T$ be families of subsets of $\mathbb N$. Suppose
$B$ and $H$ are each [analytic or coanalytic](../glossary/analytic-and-projective-sets.md)
when represented by their characteristic functions in
[Cantor space](../spaces/cantor-set/index.md).
Let $X$ be a [cofinite scale](alpha-interval-positive.md) with
$|B|\le |X|$.

The unique nonisolated point of some countable Hausdorff
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space
[displays $(B,H,T)$](alpha-triple-tests.md) if and only if

1. $B\subseteq H\subseteq T$ are [ideals](transversal-single-ideal.md)
   containing all finite sets, possibly full, and
2. $B$ is [closed below $\mathfrak b$](alpha-row-closure.md),
   meaning $\mathcal G^{\perp\perp}\subseteq B$ whenever
   $\mathcal G\subseteq B$ and $|\mathcal G|<\mathfrak b$.

## Proof

*The conditions give a display.* Each of $B$ and $H$ has
[meagre restrictions](alpha-interval-restrictions.md) by the
descriptive assumptions. The [scale construction](alpha-interval-display.md)
now applies. It uses only the ideal laws for $T$ and $H\subseteq T$
when enlarging the last ideal.

*A display gives the conditions.* Any displayed triple satisfies
the [nested ideal laws](alpha-triple-tests.md), and the cofinite
ideal of every converging array is
[closed below $\mathfrak b$](alpha-row-closure.md). $\blacksquare$

The [row bounds hypothesis gives a scale of size $\mathfrak c$](alpha-interval-columns.md),
large enough for every $B\subseteq\mathcal P(\mathbb N)$.
The [Cohen trace hypothesis excludes scales of this size](alpha-interval-cohen-scale.md).

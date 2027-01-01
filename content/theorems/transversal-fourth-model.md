---
name: 'A strongly Fréchet–Urysohn space satisfying the full transversal dichotomy and failing $\alpha_3$'
kind: general
concerns:
  properties: [countably-infinite, t2, almost-discrete, frechet-urysohn, strongly-frechet-urysohn, countable-strong-fan-tightness, strictly-frechet-urysohn, alpha-4, alpha-3, full-transversal-dichotomy, partial-transversal-dichotomy]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.fourth_model
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a countably infinite Hausdorff
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space $X$ with
the following properties.

* It has [$\alpha_4$](../properties/alpha-4.md) and the
  [full transversal dichotomy](../properties/full-transversal-dichotomy.md).
  It [fails $\alpha_3$](../properties/alpha-3.md) and
  [fails the partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
* Both $X$ and its [countable power](../operators/countable-power.md)
  are [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
  The space $X$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  and is [not strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

Write $x$ for the unique nonisolated point. A set converges to $x$
if each neighbourhood of $x$ contains all but finitely many of its
points. Call a countably infinite such set a *row*. The same $X$
also satisfies both of the following.

1. For any sequence of rows $S_n$, even with overlaps, some set
   converging to $x$ contains all but finitely many points of each
   $S_n$ if and only if for every choice of infinite
   $T_n\subseteq S_n$ there is a set converging to $x$ that meets
   every $T_n$.
2. There are pairwise disjoint rows $R_n$ for which the
   [cofinite ideal](alpha-triple-tails.md) and the
   [infinite-intersection ideal](alpha-triple-infinite.md) both
   consist exactly of the finite sets of indices.

## Proof

We supply the family of generators for the
[matrix construction with these properties](transversal-sparse-fourth.md).
The bounds [$\mathfrak p\le\mathfrak b$](pseudo-intersection-number-le-bounding-number.md)
and [$\mathfrak b\le\mathfrak c$](bounding-number-bounds.md)
give $\mathfrak b=\mathfrak c$. Thus there is a
[maximal almost disjoint family with simultaneous thinnings](transversal-sparse-mad.md)
on $\mathbb N^2$.

To check the [four conditions on the family](transversal-sparse-cofinite.md),
first observe that it contains the standard fibres and that distinct
members intersect finitely. Every infinite set meets some member
infinitely, since otherwise it could be added to the family while
preserving almost disjointness. Finally, for infinite subsets of
distinct members, one for each natural number, the thinning property
gives infinite subsets such that every finite union of members
misses at least one of them entirely.

The matrix construction now applies under $\mathfrak p=\mathfrak c$.
It gives all the asserted properties in one space, with the standard
fibres as the disjoint rows in 2. $\blacksquare$

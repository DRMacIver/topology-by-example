---
name: 'Analytic topology gives both transversal dichotomies in a countable Fréchet–Urysohn space'
kind: general
concerns:
  properties: [frechet-urysohn, countable, full-transversal-dichotomy, partial-transversal-dichotomy, alpha-3, alpha-4]
  spaces: [cantor-set, coarse-star-branch-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.dichotomies_of_analytic_topology
---
## Statement

Let $X$ be [Fréchet–Urysohn](../properties/frechet-urysohn.md).
Suppose $f\colon\mathbb N\to X$ is surjective and
$$
 \mathcal O_f=\{f^{-1}(U)\mid U\text{ is open in }X\}
$$
is [analytic](../glossary/analytic-and-projective-sets.md) in
[Cantor space](../spaces/cantor-set/index.md). Subsets of $\mathbb N$
are coded by their characteristic functions. The enumeration $f$
may repeat values.

Then $X$ satisfies both the
[full](../properties/full-transversal-dichotomy.md) and the
[partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomy.

## Proof

*Full transversals.* This is the
[analytic open set criterion](transversal-analytic-open-codes.md),
which applies to any space with such an enumeration.

*Partial transversals.* Fix $x=f(k)$. The image of a set
$I\subseteq\mathbb N$ misses a neighbourhood of $x$ exactly when
some member of $\mathcal O_f$ contains $k$ and misses $I$. The
[projection argument](transversal-analytic-open-codes.md) makes
this family of $I$ analytic. Apply the
[finite deletion theorem for converging rows](transversal-frechet-thinning.md)
at $x$. For disjoint countably infinite rows converging to $x$,
either a set converging to $x$ has infinite intersection with
infinitely many rows or finite deletions leave no infinite partial
transversal converging to $x$. This works at every point.
$\blacksquare$

## Consequences

Under these hypotheses [$\alpha_4$](../properties/alpha-4.md)
[implies $\alpha_3$](alpha-4-partial-transversal-dichotomy-implies-alpha-3.md).

The [coarser space of stars and branches](../spaces/coarse-star-branch-space/index.md)
shows the role of the Fréchet–Urysohn hypothesis. It is
[countably infinite](../spaces/coarse-star-branch-space/countably-infinite.md).
Its open codes are [$F_\sigma$ for every enumeration](../spaces/coarse-star-branch-space/results/open-codes.md),
hence [analytic](../glossary/analytic-and-projective-sets.md), and
the [partial dichotomy fails](../spaces/coarse-star-branch-space/partial-transversal-dichotomy.md).

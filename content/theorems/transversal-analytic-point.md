---
name: 'One enumeration suffices to test the full transversal dichotomy by analytic codes'
kind: general
concerns:
  properties: [full-transversal-dichotomy, countable]
  spaces: [cantor-set, tagged-level-space]
status: lean
lean: TopologyByExample.Alpha.fullAt_of_analytic
---
## Statement

Let $x$ be a point of a space $X$ and $f\colon\mathbb N\to X$
a surjection, with repetitions allowed. Regard subsets of
$\mathbb N$ as points of [Cantor space](../spaces/cantor-set/index.md)
by taking their characteristic functions.

If at least one of the following families is
[analytic](../glossary/analytic-and-projective-sets.md), then
the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $x$.

* The sets $I$ such that each neighbourhood of $x$ contains all
  but finitely many points of $f[I]$.
* The sets $I$ such that some neighbourhood of $x$ is disjoint
  from $f[I]$.

## Proof

Take disjoint countably infinite rows converging to $x$. If some
thinning has no full transversal converging to $x$, the second alternative
of the dichotomy holds. Otherwise every thinning has such a
transversal. The rows all lie in the range of $f$, so the
[analytic criterion for a single family of rows](transversal-analytic-rows.md)
gives a set converging to $x$ that contains almost all of each row.
In particular it contains almost all of infinitely many rows,
as required for the first alternative. $\blacksquare$

## An obstruction on the natural numbers

For the [tagged level space](../spaces/tagged-level-space/index.md)
at $0$, neither family is analytic for any surjection $f$.
Indeed the levels with the first tag
[witness failure of the full dichotomy at $0$](../spaces/tagged-level-space/full-transversal-dichotomy.md).
Analyticity of either family for even one such $f$ would give the
dichotomy there. $\blacksquare$

## The partial dichotomy

For a Fréchet–Urysohn space, analyticity of the family of sets of indices
whose images miss a neighbourhood of the point also gives a
[finite deletion theorem](transversal-frechet-thinning.md).

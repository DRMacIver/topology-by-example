---
name: 'Universal optimal realisation separates $\alpha_{1.5}$ from $\alpha_1$'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.Triple.UniversalOptimal.first_gap
---
## Statement

Assume [universal optimal realisation](alpha-scheduled-realization.md).
There is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space in which
[$\alpha_{1.5}$](../properties/alpha-1-5.md) holds globally and
[$\alpha_1$](../properties/alpha-1.md) fails.

## Proof

Let $D$ consist of the subsets of $\mathbb N$ outside a
[free ultrafilter](../glossary/filter-and-ultrafilter.md).
It contains every finite set and is closed under taking subsets.
A union of two members of $D$ belongs to $D$ since their
complements belong to the ultrafilter and so does the intersection
of those complements.

Put $U=\mathcal P(\mathbb N)$ and take an
[optimal realisation](alpha-scheduled-timing.md) of $(D,U,U)$
at the unique nonisolated point $x$ of a space as in the
hypothesis. The triple fails the [test for $\alpha_1$](alpha-triple-tests.md)
since $\mathbb N\notin D$. For a disjoint sequence in $D$,
the even and odd subunions are disjoint. At most one belongs to
the ultrafilter, so there is a subunion over infinitely many
indices belonging to $D$. As the second ideal is full, this gives
the test for $\alpha_{1.5}$.

By optimality, $x$ has $\alpha_{1.5}$ and fails $\alpha_1$.
Every other point is isolated and hence admits no converging
array of infinite sets. Thus the space has $\alpha_{1.5}$ and
fails $\alpha_1$. $\blacksquare$

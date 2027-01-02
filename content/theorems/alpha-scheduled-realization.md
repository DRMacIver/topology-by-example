---
name: 'The row bounds hypothesis gives optimal realisation of every nested triple'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.Triple.realize_of_bounds
---
## Statement

Assume the [row bounds hypothesis](alpha-scheduled-bounds.md).
Let $B\subseteq H\subseteq T$ be [ideals](transversal-single-ideal.md)
on $\mathbb N$ containing all finite sets. Full ideals are allowed.

There is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space whose
unique nonisolated point is an
[optimal realisation](alpha-scheduled-timing.md) of $(B,H,T)$.

## Proof

*Proper $B$.* Take the [P-point and family of tests](alpha-scheduled-matrix.md)
for this triple. Give $\mathbb N^2$ the
[corner topology](alpha-scheduled-traces.md) defined by the
orthogonal of the tests. The standard fibres belong to this
orthogonal. Hence the space has all the stated topological
properties, with $o=(0,0)$ its only nonisolated point.
The [two selection rules and the hits on infinitely many rows](alpha-scheduled-timing.md)
give optimality at $o$.

*Full $B$.* By nesting, $H$ and $T$ are full too. Use the same
topology with no tests, so every subset of the grid converges
to $o$. The argument for the topological properties applies
again. The standard fibres are a disjoint array and the entire
grid witnesses all three full ideals.

For any array at $o$ the union of its rows is countably infinite
and converges. It gives $\alpha_4$ and witnesses both rules for
any nonempty family $P$ of index sets. Each test for a rule
requires some member of $P$. Indeed, for the subunion condition
take the sequence of empty sets and for the mixed test take
all input sets empty and the function constantly zero. Thus all
requirements of optimality hold. $\blacksquare$

## Universal optimal realisation

Call the assertion that **every** nested triple has such a space
and point *universal optimal realisation*. The theorem gives this
assertion under the same hypothesis that puts
[$\mathfrak p$ strictly below the continuum](alpha-scheduled-cardinals.md).

Universal optimal realisation suffices to
[display a sequence of triples on mutually disjoint rows](alpha-scheduled-together.md),
to [prescribe the exact compatible $\alpha$-properties](alpha-scheduled-criterion.md)
and to [separate $\alpha_{1.5}$ from $\alpha_1$](alpha-scheduled-first-gap.md).

By the [consistency of the row bounds hypothesis](alpha-bounds-consistent.md),
universal optimal realisation is therefore consistent with
$\mathfrak p<\mathfrak c$.

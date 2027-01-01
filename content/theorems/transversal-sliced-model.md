---
name: 'An almost-disjoint family giving the full transversal dichotomy and $\alpha_4$ without $\alpha_3$'
kind: general
concerns:
  properties: [countably-infinite, t2, almost-discrete, frechet-urysohn, strongly-frechet-urysohn, alpha-4, alpha-3, full-transversal-dichotomy, partial-transversal-dichotomy]
  spaces: [labelled-almost-disjoint-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Sliced.of_mad
---
## Statement

Suppose some infinite
[maximal almost-disjoint family](../glossary/almost-disjoint-family-and-tower.md)
on $\mathbb N$ has the [thinning property](transversal-sliced-capture.md).

There is a [countably infinite](../properties/countably-infinite.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
space with [$\alpha_4$](../properties/alpha-4.md) and
[cofinite capture on every row](transversal-all-rows.md)
at every point, failing [$\alpha_3$](../properties/alpha-3.md).
It satisfies the [unrestricted](transversal-overlap.md) and ordinary
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
and fails the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

Use the [countable labelling argument](countable-slicing-of-mad-family.md)
on the given family. It first restricts the family to a set meeting
infinitely many members infinitely, discards finite traces and
identifies the restriction with $\mathbb N$. The resulting maximal
almost-disjoint family $\mathcal F$ has two disjoint subfamilies
$\mathcal A,\mathcal B$, the members labelled zero and one, each
meeting every infinite support in infinitely many members.

The thinning property passes to the restriction. Indeed, lift the
input sequence of distinct traces to distinct original members,
thin the given infinite subsets inside these members and return to
the traces. Any finite union of traces meeting all the new sets
would lift to such a finite union of original members.

Give $\mathbb N$ the topology of the
[cofinite capture theorem](transversal-sliced-capture.md) using
$\mathcal A$. That theorem gives cofinite capture on every row at
$0$. It holds vacuously at isolated points. This implies both forms
of the full dichotomy by weakening the conclusion.

This is a [labelled almost-disjoint space](../spaces/labelled-almost-disjoint-space/index.md).
Each member of $\mathcal B$ converges to $0$, so $0$ is nonisolated.
Every other singleton is open and closed, giving Hausdorffness.
If $0$ lies in the closure of a set omitting it, the set must meet
a converging set infinitely, by the definition of the topology.
An enumeration of the intersection proves the
[Fréchet–Urysohn property](../properties/frechet-urysohn.md).

The labelling gives
[$\alpha_4$](../spaces/labelled-almost-disjoint-space/alpha-4.md)
and [failure of $\alpha_3$](../spaces/labelled-almost-disjoint-space/alpha-3.md).
In particular the space is
[strongly Fréchet–Urysohn](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md).
The [partial dichotomy would give $\alpha_3$](alpha-4-partial-transversal-dichotomy-implies-alpha-3.md). $\blacksquare$

The required [family exists in ZFC](transversal-escaping-mad.md).
There are simpler constructions when
[$\mathfrak a<\mathfrak d$](transversal-sliced-dominating.md),
[$\mathfrak b=\mathfrak c$](transversal-sliced-bounding.md) or
[$\mathfrak d=\mathfrak c$](transversal-sliced-continuum.md).

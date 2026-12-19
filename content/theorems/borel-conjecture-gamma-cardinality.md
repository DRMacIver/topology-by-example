---
name: Borel’s conjecture bounds the size of metrizable γ-spaces
kind: general
status: lean
axioms: [borel-conjecture]
lean: TopologyByExample.SelectionPrinciples.GerlitsNagy.cardinal_lt_pseudoIntersectionNumber
concerns: {properties: [metrizable, countable]}
---
## Statement

If [Borel’s conjecture](../axioms/borel-conjecture.md) holds,
every metrizable space $X$ satisfying
[$S_1(\Omega,\Gamma)$](gamma-cover-diagonal-selection.md)
has cardinality strictly below the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$.

## Proof

A $\gamma$-space has the [$\delta$ property](gamma-strong-measure-zero.md).
The [countability theorem](borel-conjecture-delta-images.md) applied
to the identity map gives $|X|\le\aleph_0$.

To see that $\mathfrak p>\aleph_0$, take a countably infinite family
$F_0,F_1,\ldots$ of subsets of $\mathbb N$ with all finite intersections
infinite. Choose strictly increasing $m_n\in F_0\cap\cdots\cap F_n$.
The set of choices is an infinite pseudo-intersection. For a finite
family the intersection itself suffices. $\blacksquare$

---
name: 'The Cohen trace hypothesis gives $\mathfrak p=\mathfrak b<\mathfrak c$ with triples that cannot be displayed'
kind: general
axioms: [cohen-row-traces]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.cohen_obstruction
---
## Statement

Assume the [Cohen trace hypothesis](../axioms/cohen-row-traces.md).
Then the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
and the [bounding number](bounding-dominating-splitting-numbers.md)
satisfy $\mathfrak p=\mathfrak b<\mathfrak c$. Some nested triple
of ideals on $\mathbb N$ containing the finite sets admits no
[display](alpha-triple-tests.md) at any point of any space.

## Proof

*Cardinals.* Countable traces give
[$\mathfrak b=\aleph_1$](cohen-traces-bounding.md).
Since [$\aleph_1\le\mathfrak p\le\mathfrak b$](pseudo-intersection-number-le-bounding-number.md)
and the hypothesis gives $\mathfrak c=\aleph_2$, the stated
relations follow. In particular [every ideal is closed below
$\mathfrak b$](alpha-row-pseudo-intersections.md).

*An obstruction.* Take any [free ultrafilter](../glossary/filter-and-ultrafilter.md)
$p$ on $\mathbb N$. The family
$D_p=\{E\subseteq\mathbb N\mid\mathbb N\setminus E\in p\}$
consists of the sets outside $p$. It is an ideal
containing the finite sets since $p$ contains all cofinite sets
and is closed under finite intersections and supersets.
If $D_p$ were a cofinite row ideal, the
[positive partition theorem](alpha-row-selectors.md) applied to
$\mathbb N$ would give disjoint members of $p$, which is impossible.
Thus $(D_p,D_p,D_p)$ cannot be displayed. $\blacksquare$

One can also use the [fixed $F_\sigma$ ideal of sets with bounded
block intersections](alpha-row-blocks-cohen.md).

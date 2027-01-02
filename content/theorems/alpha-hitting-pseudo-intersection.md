---
name: 'Small hitting subfamilies of nonmeagre families force $\mathfrak p<\mathfrak b$'
kind: general
status: lean
lean: TopologyByExample.Alpha.NonmeagreHittingBelowBounding.p_lt
---
## Statement

Suppose every [nonmeagre](../glossary/meagre-and-nowhere-dense.md)
family of subsets of $\mathbb N$, viewed via characteristic
functions in Cantor space, has a
[hitting subfamily](alpha-hitting-comparison.md) of size less than
the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$. Then the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
satisfies $\mathfrak p<\mathfrak b$.

## Proof

Extend the cofinite filter on $\mathbb N$ to a
[free ultrafilter](../glossary/filter-and-ultrafilter.md) $p$.
The sets outside $p$ form a proper ideal $\mathcal I$ containing
the finite sets, since they are exactly the complements of
members of $p$.

This ideal is nonmeagre by the
[finite block criterion](nonmeagre-hereditary-blocks.md).
Indeed, given pairwise disjoint nonempty finite blocks, the union
of the even blocks and the union of the odd blocks are disjoint.
At least one union lies outside $p$, giving an ideal member
containing infinitely many whole blocks.

If $\mathfrak p=\mathfrak b$, [every such ideal is closed below
$\mathfrak b$](alpha-row-pseudo-intersections.md). By the
[fullness criterion](alpha-hitting-closed.md) our hypothesis would
make $\mathcal I$ full, contradicting properness. Since
[$\mathfrak p\le\mathfrak b$](pseudo-intersection-number-le-bounding-number.md),
the inequality is strict. $\blacksquare$

In particular the [Cohen trace hypothesis](../axioms/cohen-row-traces.md)
rules out the small hitting assertion for nonmeagre families, since
it [gives equality](alpha-triple-cohen.md). It still gives
[the implication from $\alpha_{1.5}$ to $\alpha_1$](cohen-alpha-1-5-implies-alpha-1.md).

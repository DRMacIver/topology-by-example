---
name: 'The Cohen trace hypothesis excludes cofinite scales of size continuum'
kind: general
axioms: [cohen-row-traces]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.no_large_scale
---
## Statement

Under the [Cohen trace hypothesis](../axioms/cohen-row-traces.md),
every [cofinite scale](alpha-interval-positive.md) $X$ has
$|X|<\mathfrak c$, where $\mathfrak c=2^{\aleph_0}$.

## Proof

Suppose $|X|\ge\mathfrak c$. Let $B$ be the
[ideal $\mathrm{ED}_{\mathrm{fin}}$](alpha-row-blocks.md) of
sets with uniformly bounded intersections with fixed disjoint
blocks of sizes $1,2,3,\dots$ partitioning $\mathbb N$.
It has size at most $\mathfrak c$ and is $F_\sigma$ in Cantor
space, hence [analytic](../glossary/analytic-and-projective-sets.md).

Under the given hypothesis $B$ is
[closed below $\mathfrak b$ but cannot occur as a cofinite row ideal](alpha-row-blocks-cohen.md).
Yet the [criterion for analytic ideals](alpha-interval-analytic.md)
applies with $B=H=T$ since $|B|\le|X|$. It gives a disjoint
converging array with cofinite ideal $B$, a contradiction.
$\blacksquare$

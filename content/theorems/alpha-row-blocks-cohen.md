---
name: 'Under the Cohen trace hypothesis $\mathrm{ED}_{\mathrm{fin}}$ is closed below $\mathfrak b$ but cannot be a cofinite row ideal'
kind: general
concerns:
  spaces: [cantor-set]
axioms: [cohen-row-traces]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.occupancy_no_rows
---
## Statement

Assume the [Cohen trace hypothesis](../axioms/cohen-row-traces.md).
Take the [ideal $\mathrm{ED}_{\mathrm{fin}}$](alpha-row-blocks.md)
of sets with uniformly bounded intersections with the fixed
blocks of sizes $1,2,3,\ldots$. This ideal is
[closed below $\mathfrak b$](alpha-row-closure.md). No
[converging array](alpha-triple-tails.md) in any space has
$\mathrm{ED}_{\mathrm{fin}}$ as its cofinite ideal, even allowing
overlaps.

## Proof

The hypothesis gives [$\mathfrak p=\mathfrak b$](alpha-triple-cohen.md),
so [every ideal is closed below $\mathfrak b$](alpha-row-pseudo-intersections.md).

Suppose some array had this cofinite ideal. The whole set of
labels is outside the ideal because the block sizes are unbounded.
The [positive selector theorem](alpha-row-selectors.md) would give
a set outside the ideal meeting each block at most once. Every
such set belongs to $\mathrm{ED}_{\mathrm{fin}}$ with bound one,
a contradiction. $\blacksquare$

This obstruction also [limits the size of cofinite scales](alpha-interval-cohen-scale.md).

The same ideal can [always occupy both later positions](alpha-row-positions.md).

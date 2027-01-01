---
name: 'Testing small hitting subfamilies on families closed below $\mathfrak b$'
kind: general
status: lean
lean: TopologyByExample.Alpha.nonmeagre_iff_full
---
## Statement

The following are equivalent, with families of subsets of
$\mathbb N$ viewed in Cantor space.

1. Every [nonmeagre](../glossary/meagre-and-nowhere-dense.md)
   family has a [hitting subfamily](alpha-hitting-comparison.md)
   of size below the [bounding number](bounding-dominating-splitting-numbers.md)
   $\mathfrak b$.
2. Every nonmeagre family [closed below $\mathfrak b$](alpha-row-closure.md)
   is the full power set.

## Proof

*From hitting to fullness.* Let $\mathcal I$ be nonmeagre and
closed below $\mathfrak b$. The first assertion makes its
[hull full](alpha-hitting-full.md). By
[minimality of the hull](alpha-hitting-hull.md) this hull is
$\mathcal I$ itself.

*From fullness to hitting.* For an arbitrary nonmeagre family
$\mathcal I$, its hull contains it and so is nonmeagre. The hull
is closed below $\mathfrak b$, so the second assertion makes it
full. The same characterisation of fullness gives a hitting
subfamily of $\mathcal I$ of size below $\mathfrak b$.
$\blacksquare$

When $\mathfrak b=\mathfrak c$, it suffices to test
[one array at a time in countable spaces](alpha-hitting-display.md).

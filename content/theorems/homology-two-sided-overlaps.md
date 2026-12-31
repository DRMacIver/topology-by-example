---
name: Homology of spaces built with two sides at each step
kind: general
concerns: {properties: [contractible, trivial-first-homology, torsion-free-homology]}
status: lean
lean: TopologyByExample.ChartLoops.Cover.higher
---
## Statement

Let $X$ have the [well-ordered open cover with two sides at each step](free-groups-two-sided-overlaps.md).
Then $H_n(X;R)=0$ for all commutative rings $R$ and all $n\ge 2$.

## Proof

The initial chart and each new chart are contractible. The initial
chart has no earlier charts, so its overlap is empty. The overlap
of a new chart with the earlier union is the disjoint union of two
contractible open sets. Its positive homology therefore vanishes.
In degree $n\ge 2$ these are exactly the conditions for
[vanishing on a well-ordered open cover](homology-well-ordered-cover.md). $\blacksquare$

---
value: false
status: lean
lean: TopologyByExample.CWComplexes.universalDendrite_not_cw
---
Removing a [branch point](results/branch-points.md) leaves infinitely many
connected components. Yet this dendrite is [compact](compact.md), so any
CW structure would have only finitely many cells. After deleting one point,
each open cell that misses it remains connected. In the cell containing it,
the punctured coordinate ball is covered by finitely many convex sets, obtained
by requiring one coordinate to be strictly above or strictly below the
corresponding coordinate of the point. In dimension zero nothing remains.
This would give only finitely many components. $\blacksquare$

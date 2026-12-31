---
value: true
status: lean
lean: TopologyByExample.RationalTips.paracompact
---
Let $\mathcal U$ be an open cover. Restrict it to the ground copy
$x\mapsto g_{x,0}$ to obtain an open cover of the real line.
As [metrizable spaces are paracompact](../../theorems/metrizable-implies-paracompact.md),
there is a locally finite open refinement $\mathcal W$ on the line.

The sets $p^{-1}(W)$ for $W\in\mathcal W$ form an open cover.
They refine $\mathcal U$ because any $U$ containing $g_{x,0}$ contains
the whole fibre over $x$. For each point $y$, pull back a neighbourhood
of $p(y)$ meeting only finitely many members of $\mathcal W$.
The result meets only finitely many of the inverse images. $\blacksquare$

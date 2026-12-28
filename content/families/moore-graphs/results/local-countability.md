---
name: 'Compact neighbourhoods give countable stars'
order: 11
status: lean
lean: TopologyByExample.MooreGraphs.Data.locallyCountable_of_weaklyLocallyCompact
---
## Statement

If every point has a compact neighbourhood, then $X(A)$ is
[locally countable](../../../properties/locally-countable.md).

## Proof

Take a [closed star](../values/zero-dimensional.md) inside a
compact neighbourhood of $v_x$. This star is compact, so its
differences from later stars are [finite](compact-stars.md).
Their union contains every edge of the chosen star. The remaining
point is $v_x$. At edges use singletons. $\blacksquare$

---
name: 'Closed subsets along a shrinking family'
kind: general
concerns:
  properties: [countably-paracompact]
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.vanishes
---
## Statement

Let $X$ be [countably paracompact](../properties/countably-paracompact.md).
Suppose every neighbourhood of $x$ contains $D_n$ for all sufficiently
large $n$. If the closed sets $E_n\subseteq\overline{D_n}$ decrease
and have empty intersection, some $E_n$ is empty.

## Proof

Take [open expansions](countably-paracompact-decreasing-closed-sets.md)
$G_n\supseteq E_n$ whose closures have empty intersection. Choose $j$
with $x\notin\overline{G_j}$. For some $n\ge j$ we have
$D_n\subseteq X\setminus\overline{G_j}$. Thus $\overline{D_n}$ misses
$G_j$, whereas $E_n\subseteq E_j\subseteq G_j$. This gives $E_n=\varnothing$.
$\blacksquare$

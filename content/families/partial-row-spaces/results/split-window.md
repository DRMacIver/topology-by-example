---
name: 'A window without connected open neighbourhoods'
order: 10
when: [dense]
status: lean
lean: TopologyByExample.InitialRows.split_window
---
## Statement

Let $D$ be dense in $2^L$ and suppose $L_{<a}$ is infinite. The
window testing $0$ at $a$ contains no nonempty connected open set.

## Proof

Take any nonempty open subset $V$ of this window and a window $W$
inside $V$. Choose an $i<a$ untested by $W$. Every prefix in $V$
reaches $i$, so the two possible bits at $i$ split $V$ into disjoint
open sets. Both meet $W$ by [finite realisability](windows.md).
Hence $V$ is disconnected. $\blacksquare$

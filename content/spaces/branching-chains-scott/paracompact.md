---
value: false
status: lean
lean: TopologyByExample.BranchingChains.not_paracompactSpace
---
## Proof

For each finite $s\subseteq\mathbb N$, take the set consisting of
$x_{s,0}$ and all points other than chain bottoms. These sets are open
because they are upward closed and contain a tail of every chain.
They cover the space, and each contains only one bottom point.

In an open refinement covering the space, choose a member $V_s$
containing $x_{s,0}$ for each $s$. The chosen members are distinct
and each $V_s$ contains its entire chain. Yet every nonempty open
set [meets infinitely many chains](core-compact.md), so the
refinement cannot be locally finite. $\blacksquare$

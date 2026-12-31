---
value: true
status: lean
lean: TopologyByExample.Spaces.DoubledFenceEdges.paracompact
---
Write an open cover as $\{q^{-1}(U):U\in\mathcal U\}$ with each $U$
open in the original fan. Since $q$ is onto, $\mathcal U$ covers
the fan. Take a locally finite open refinement there by
[paracompactness](../fence-fan/paracompact.md).
Its inverse images give an open refinement of the given cover.
At each $x\in X$ pull back a neighbourhood of $q(x)$ meeting
only finitely many members of the refinement on the fan.
This proves local finiteness. $\blacksquare$

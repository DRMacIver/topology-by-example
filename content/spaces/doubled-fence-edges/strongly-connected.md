---
value: true
status: lean
lean: TopologyByExample.Spaces.DoubledFenceEdges.stronglyConnected
---
Let $f:X\to\mathbb R$ be continuous. The two copies of an edge point
have the same open neighbourhoods, so $f$ agrees on them.
Choose a section $s$ of $q$ by taking the first copy of each edge
point. It is continuous since $s^{-1}(q^{-1}(U))=U$ for every
open $U$ in the fan. By
[strong connectedness of the fan](../fence-fan/strongly-connected.md),
$f\circ s$ is constant. Hence $f=(f\circ s)\circ q$ is constant.
$\blacksquare$

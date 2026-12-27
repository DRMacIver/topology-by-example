---
name: 'Closed sets of vertices'
order: 1
status: lean
lean: TopologyByExample.MooreGraphs.Data.isClosed_vertex_image
---
## Statement

For every $S\subseteq V$ the set $\{v_x:x\in S\}$ is closed in $X(A)$.

## Proof

Its complement contains all the edges. At any vertex in the
complement the whole star $B(x,0)$ is still in the complement. $\blacksquare$

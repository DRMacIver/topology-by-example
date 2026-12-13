---
value: true
status: lean
lean: TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.semiregularSpace
---
## Proof

Each open Bernstein edge is metrizable and hence regular. For a vertex $x$ in an open set $W$, pick a regular open neighbourhood $V$ of $x$ in the semiregular space $X$ whose internal edges lie in $W$, and form an open half-edge neighbourhood $W_0$ over $V$ with collar radii halved relative to $W$. Every vertex in $\operatorname{int}(\overline{W_0})$ lies in $\operatorname{int}_X(\overline{V}) = V$, and every edge point in $\operatorname{int}(\overline{W_0})$ lies in $W$ by openness of each edge; thus $\operatorname{int}(\overline{W_0})$ is a regular open neighbourhood of $x$ contained in $W$. $\blacksquare$

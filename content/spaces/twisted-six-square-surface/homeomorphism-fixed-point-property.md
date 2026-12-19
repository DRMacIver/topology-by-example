---
value: false
status: lean
lean: TopologyByExample.CWSurface.hfpp
lean_proof: TopologyByExample.CWSurface.hfpp true
---
Let $s$ interchange $e_1,e_2$ and fix $e_0$, preserving the parameter
on every edge. Exchange the end graphs by $s$. Exchange cylinders $1,2$
by $(x,t)\mapsto(s(x),1-t)$. On cylinder $0$ use
$(x,t)\mapsto(s(\tau(x)),1-t)$. This agrees with the end maps because
$s$ and $\tau$ commute and the right end is glued by $\tau$.

The resulting continuous map squares to the identity. Its only possible
fixed points are on $C_0\times\{1/2\}$, where $s\tau$ interchanges the
vertices and exchanges the two open edges. Thus it is a fixed-point-free
homeomorphism. $\blacksquare$

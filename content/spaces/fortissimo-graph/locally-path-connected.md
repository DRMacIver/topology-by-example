---
value: true
status: lean
lean: TopologyByExample.FortissimoGraph.locallyPathConnected
---
## Proof

Within $S(V)$ each edge is joined by a path to any of its endpoints in
$V$. Start at the endpoint and take the value of the edge at every
positive time. This is continuous since every neighbourhood of the
endpoint contains the edge. Any two vertices $x,y$ in $V$ are therefore
joined through $[x,y]$. The nonempty open stars and the isolated edge
singletons give a base of path connected sets. $\blacksquare$

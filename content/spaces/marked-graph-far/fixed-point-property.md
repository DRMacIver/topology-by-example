---
value: false
status: lean
lean: TopologyByExample.MarkedGraph.Double.far_not_fpp
---
Send $0,1,2,3$ to $3,0,3,0$ respectively. For either arc of
the circle from $0$ to $1$, walk from $3$ to $1$ and then along
the other arc to $0$. Each pendant edge has equal image endpoints,
so it admits a walk of length zero. The
[avoiding-walk construction](../../theorems/marked-graph-extensions.md)
replaces these constant walks by trips out and back along other edges.
It gives an ordinary continuous self-map with finite fibres moving all
points. Since it exchanges the marks it [remains continuous](../../theorems/marked-coarsening-maps.md)
on $X[A]$. $\blacksquare$

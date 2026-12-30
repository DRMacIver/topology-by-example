---
value: false
status: lean
lean: TopologyByExample.BoundaryGerms.not_fixed_point
---
## Proof

Take a duplicated point $(a,0)$ and consider the ordinary
self-map of the square
$$
(x,y)\longmapsto\left(a,\frac{y+|x-a|}{2}\right).
$$
It maps into the square and has just one fixed point, $(a,0)$.
Every other point goes above the lower edge. Thus we can
[lift the map and exchange the copies](../../theorems/compact-open-patch-duplication-no-fixed-point.md)
of $(a,0)$ to obtain a continuous self-map without a fixed
point. $\blacksquare$

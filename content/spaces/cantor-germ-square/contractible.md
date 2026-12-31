---
value: true
status: lean
lean: TopologyByExample.BoundaryGerms.contractible
---
## Proof

On the ordinary square put $H_t(x,y)=(x,\max(y,t))$.
Then $H_0$ is the identity and $H_t$ misses the lower edge
for every $t>0$. The projection is therefore a
[homotopy equivalence](../../theorems/compact-open-patch-duplication-homotopy.md)
onto the contractible square. Explicitly, lift $H_t$ in each
chart and then contract the common top edge. $\blacksquare$

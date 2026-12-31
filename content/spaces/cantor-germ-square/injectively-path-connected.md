---
value: true
status: lean
lean: TopologyByExample.BoundaryGerms.injective_paths
---
## Proof

Points with distinct projections can even be
[joined by an arc](results/arc-test.md). For the two copies over
$(a,0)$, choose $b\in[0,1]$ with $b\ne a$ and put $h(t)=t(1-t)$.
Use the loop in the ordinary square
$$
p(t)=\big(a+(b-a)t h(t),\ h(t)\big).
$$
It lies in the square since $0\le t h(t)\le 1$. Off the endpoints
the height is positive, and the two coordinates determine $t$
by division. Thus only the endpoints share a value.

[Lift the loop](../../theorems/compact-open-patch-duplication-lift-path.md)
with the two different copies as its endpoints. The lift is an
injective path. $\blacksquare$

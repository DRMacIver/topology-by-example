---
value: true
status: lean
lean: TopologyByExample.EarringTorus.Example.metrizable
---
The compact CW complex $K$ is [metrizable](../../theorems/cw-complex-compact-implies-metrizable.md).
Embed $X$ in
$K\times\mathbb R^5$ using $q(t)=(t(1-t),t^2(1-t))$ and
the usual planar model of the earring with $o=0$. The maps on the
three summands are
$$
y\mapsto(y,0,0,0),\qquad
(r,t)\mapsto(a(t),r,rq(t),0),\qquad
(t,z)\mapsto(a(t),1,q(t),(1-t)z).
$$
They agree on the identifications. The vector $q(t)$ determines
$t$ by the ratio of its coordinates away from the two ends, where
it vanishes. At the seam $t=1$ the last vector is zero, while at
$t=0$ it records $z$. Thus there are no further identifications.
The induced continuous injection is an embedding by
[compactness](compact.md). $\blacksquare$

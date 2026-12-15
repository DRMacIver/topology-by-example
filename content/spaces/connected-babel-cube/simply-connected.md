---
value: false
status: lean
lean: TopologyByExample.ConnectedBabelCube.not_simplyConnectedSpace
---
The [pseudocircle](../pseudocircle/index.md) $P$ is finite and connected, hence path connected
(as every factor is, see the [path-connectedness page](path-connected.md)), and it is
[not simply connected](../pseudocircle/simply-connected.md). By
[the retract result](results/finite-retracts.md) there are continuous maps $s : P \to \mathcal{C}$
and $r : \mathcal{C} \to P$ with $r \circ s = \mathrm{id}_P$. We show that a path connected retract
of a simply connected space is simply connected.

Let $p$ and $q$ be paths in $P$ with the same endpoints $a$ and $b$. If $\mathcal{C}$ were simply
connected, the paths $s \circ p$ and $s \circ q$ from $s(a)$ to $s(b)$ would be homotopic relative
to their endpoints; composing such a homotopy with $r$ gives a homotopy relative to the endpoints
from $r \circ s \circ p = p$ to $r \circ s \circ q = q$. Since $P$ is path connected, it would be
simply connected. $\blacksquare$

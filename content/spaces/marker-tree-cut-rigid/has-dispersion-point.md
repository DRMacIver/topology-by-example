---
value: true
status: lean
lean: TopologyByExample.MarkerCut.MarkerRigidCut.hasDispersionPoint
---
## Proof

The point $p$ is a dispersion point. The [proof for the tree over $\mathbb{N}$](../marker-tree-nat-rigid/has-dispersion-point.md) is written for every base: besides what the construction needs, it uses only that $Z$ is totally separated, and $Z$ is [totally separated](../rsw-two-coordinate-section/totally-separated.md).

In outline: clopen sets separate two points of $W$ unless both lie in one of the finite sets $v_\mu(R_\mu)$, so $W$, and with it $X \setminus \{p\}$, is totally disconnected. Every nonempty clopen subset of $W$ is unbounded, because it contains the root of a copy of complete Erdős space inside some piece. Hence a clopen subset of $X$ that omits $p$ is empty, and $X$ is connected. $\blacksquare$

---
value: true
status: lean
lean: TopologyByExample.ExtendedTopologistsSineCurve.injectivelyPathConnectedSpace
---
The graph $G$ is homeomorphic to $(0, 1]$ via the continuous bijection $x \mapsto (x, \sin(1/x))$ whose inverse is the continuous first-coordinate projection $(x, y) \mapsto x$; since $(0, 1]$ is arc connected, so is $G$. The vertical segment $L$ and the horizontal segment $H$ are arc connected and meet at $(0, 1)$. Their union $L \cup H$ meets $G$ at $(2/\pi, 1)$. Applying the [union theorem for intersecting arc-connected subspaces](../../theorems/intersecting-arc-connected-subspaces.md) twice shows that $T = G \cup L \cup H$ is arc connected. $\blacksquare$

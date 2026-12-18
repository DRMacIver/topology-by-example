---
value: true
status: lean
lean: TopologyByExample.HalfDisc.locallyInjectivelyPathConnectedSpace
---
## Proof

In the [open upper half-plane $H$](results/open-half-plane-euclidean.md), Euclidean open discs form a base of injectively path connected open neighbourhoods.

At a point $(x, 0) \in L$, consider a basic open neighbourhood $U = \{(x, 0)\} \cup H_r(x)$ with $r > 0$. The open half-disc $H_r(x)$ is convex and carries the Euclidean topology, so any two distinct points of $H_r(x)$ are joined by a straight line segment, which is an arc in $U$. Moreover, the vertical segment $\gamma(t) = (x, tr/2)$ ($t \in I$) from $(x, 0)$ to $(x, r/2)$ is injective by its second coordinate and continuous: on $(0, 1]$ it maps into the Euclidean subspace $H$, while at $t = 0$ every basic neighbourhood $\{(x, 0)\} \cup H_\varepsilon(x)$ contains $\gamma(t)$ for $0 \le t < 2\varepsilon/r$. For any point $q \in H_r(x)$, concatenating $\gamma$ with the straight segment in $H_r(x)$ from $(x, r/2)$ to $q$ and applying the theorem on [joining arcs in Hausdorff spaces](../../theorems/joining-arcs-in-hausdorff-spaces.md) yields an arc in $U$ from $(x, 0)$ to $q$. Thus $U$ is injectively path connected, and the sets $\{(x, 0)\} \cup H_r(x)$ form a base of injectively path connected open neighbourhoods at $(x, 0)$. $\blacksquare$

---
value: true
status: lean
lean: TopologyByExample.AlexandroffSquare.injectivelyPathConnectedSpace
---
Let $(x_1, y_1)$ and $(x_2, y_2)$ be two distinct points of $X$. The [vertical lines](results/arcs.md) and the [diagonal](results/diagonal-arc.md) are homeomorphic to the unit interval $[0, 1]$, so any two distinct points on the same vertical line or on the diagonal are joined by an arc.

If $x_1 = x_2$, then $(x_1, y_1)$ and $(x_2, y_2)$ lie on the same vertical line and are joined directly by an arc. Otherwise $x_1 \ne x_2$. Then $(x_1, y_1)$ is either equal to $(x_1, x_1)$ or joined to it by an arc along its vertical line; $(x_1, x_1)$ is joined to $(x_2, x_2)$ by an arc along the diagonal; and $(x_2, x_2)$ is either equal to $(x_2, y_2)$ or joined to it by an arc along its vertical line. Since $X$ is [Hausdorff](t2.md), applying the theorem on [joining arcs in Hausdorff spaces](../../theorems/joining-arcs-in-hausdorff-spaces.md) (at most twice) yields an arc from $(x_1, y_1)$ to $(x_2, y_2)$. $\blacksquare$

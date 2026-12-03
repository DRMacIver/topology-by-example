---
value: false
status: lean
lean: TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
---
Define $i : \omega_1 \to L$ into the long ray $L = \omega_1 \times [0, 1)$ by $i(\alpha) = (\alpha, 0)$. For each $(\beta, t) \in L$, the preimage of $\{z \in L : z < (\beta, t)\}$ is $\{\alpha < \omega_1 : \alpha < \beta\}$ when $t = 0$ and $\{\alpha < \omega_1 : \alpha < \beta + 1\}$ when $t > 0$, while the preimage of $\{z \in L : z > (\beta, t)\}$ is $\{\alpha < \omega_1 : \alpha > \beta\}$. Taking $t = 0$ realises every subbasic open ray of $\omega_1$ as a preimage, so $i$ is a topological embedding. Its image is closed in $L$ because every point $(\alpha, t)$ with $t > 0$ lies in the open interval $((\alpha, 0), (\alpha + 1, 0))$, which misses the image of $i$.

The compact ordinal interval $[0, \omega_1]$ [embeds as a closed subspace of the continuum cube](../../theorems/closed-ordinal-embeds-continuum-cube.md). Taking the product of these two closed embeddings gives a closed copy of the [non-normal space $\omega_1 \times [0, \omega_1]$](../omega-one-times-successor/normal.md). Since closed subspaces of normal spaces are normal, this product is not normal. $\blacksquare$

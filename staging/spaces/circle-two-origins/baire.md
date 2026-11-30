---
value: true
status: lean
lean: TopologyByExample.CircleTwoOrigins.baireSpace
---
Let $U = X \setminus \{b\}$, the image of $\varphi_0$. The map $\varphi_0$ is a continuous
bijection from the circle onto $U$, being the composite of the inclusion of $S^1 \times \{0\}$ in
$S^1 \times \{0, 1\}$ and the quotient map, and it maps open sets to open sets: for $V$ open in
$S^1$, $\varphi_0^{-1}(\varphi_0(V)) = V$ and $\varphi_1^{-1}(\varphi_0(V)) = V \setminus \{1\}$.
So $U$ is open and homeomorphic to the circle, which is a compact metric space and so a Baire
space, since [completely metrizable spaces are Baire spaces](../../theorems/completely-metrizable-implies-baire.md).
It is dense, since every neighbourhood of $b$ contains points $e^{it}$ with $t \ne 0$ small. So
$X$ is a Baire space, since
[a space with a dense open Baire subspace is a Baire space](../../theorems/baire-dense-open-subspace.md).
$\blacksquare$

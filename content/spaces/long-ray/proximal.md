---
value: true
status: lean
lean: TopologyByExample.PointGames.longRay
lean_proof: TopologyByExample.PointGames.longRay.1
---
For each $\alpha<\omega_1$ clip the ray to the interval from $(\alpha,0)$ to $(\alpha+1,0)$, mapping points outside to the nearer endpoint. Identify this interval homeomorphically with $[0,1]$ and subtract the value at the left endpoint. These continuous coordinates give an embedding. Indeed, for $x<y$ the clipping for the unit interval starting at the ordinal part of $x$ strictly separates the points. Since clipping is monotone, the same test detects the open order rays. Each point has only countably many nonzero coordinates.

The resulting image in the [proximal group of countably supported functions](../../theorems/corson-compact-implies-proximal.md) is closed. Indeed, the group is Fréchet–Urysohn, and any sequence in the image has a subsequence converging in the image by sequential compactness. Hausdorffness identifies the two limits. Restrict the group's game strategy to this closed subspace. $\blacksquare$

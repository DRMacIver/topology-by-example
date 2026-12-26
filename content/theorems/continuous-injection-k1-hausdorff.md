---
name: "Continuous injections and $k_1$-Hausdorff spaces"
kind: general
concerns: {properties: [k1-hausdorff]}
status: lean
lean: TopologyByExample.CompactTests.KOneHausdorff.of_injective
---
## Statement

Let $f\colon X\to Y$ be a continuous injection.
If $Y$ is [$k_1$-Hausdorff](../properties/k1-hausdorff.md), so is $X$.

## Proof

For compact $K\subseteq X$, the image $f[K]$ is compact, hence
Hausdorff. Take two distinct points of $K$. Their images have disjoint
open neighbourhoods in $f[K]$, whose preimages in $K$ separate the points. $\blacksquare$

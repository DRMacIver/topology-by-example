---
name: "Arbitrary products of $k_1$-Hausdorff spaces"
kind: general
concerns: {properties: [k1-hausdorff]}
status: lean
lean: TopologyByExample.CompactTests.KOneHausdorff.pi
---
## Statement

If each $X_i$ is [$k_1$-Hausdorff](../properties/k1-hausdorff.md),
then so is $\prod_{i\in I} X_i$.

## Proof

Take a compact set $K$ in the product. Each projection $\pi_i[K]$
is compact and therefore Hausdorff. Two distinct points of $K$ differ
in some coordinate $i$. Separate their $i$th coordinates by disjoint
open sets in $\pi_i[K]$ and take preimages in $K$. $\blacksquare$

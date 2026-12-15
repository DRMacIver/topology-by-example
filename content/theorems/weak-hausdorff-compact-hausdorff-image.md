---
name: Compact Hausdorff images in weak Hausdorff spaces
kind: general
status: lean
lean: TopologyByExample.CompactTests.hausdorff_image
concerns:
  properties: [weak-hausdorff, compact, t2]
---
## Statement

Let $f:K\to X$ be a continuous map from a compact Hausdorff space into
a [weak Hausdorff](../properties/weak-hausdorff.md) space.
Then $f(K)$ is Hausdorff in the subspace topology.

## Proof

The [square](product-weak-hausdorff.md) $X\times X$ is weak Hausdorff.
The image of the continuous map $x\mapsto (f(x),f(x))$ on $K$ is
therefore closed in $X\times X$. In particular the diagonal of $f(K)$
is closed in $f(K)\times f(K)$, as required. $\blacksquare$

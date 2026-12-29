---
name: 'Testing relative closedness in a compactly generated space'
kind: general
concerns: {properties: [k2-space, k1-space]}
status: lean
lean: TopologyByExample.CompactTests.onOpens_of_compactlyGenerated
---
## Statement

Let $U$ be open in a [compactly generated](../properties/k2-space.md)
space $X$. Suppose $A\subseteq X$ and $A\cap L$ is closed in $L$
for each compact $L\subseteq U$. Then $(X\setminus U)\cup A$ is
closed in $X$. Equivalently, $A\cap U$ is closed in $U$.

## Proof

Take a continuous map $f\colon K\to X$ from a compact Hausdorff
space. At each point of $f^{-1}(U\setminus A)$ choose a closed
neighbourhood $B$ inside $f^{-1}(U)$. Its image $L=f(B)$ is a
compact subset of $U$. Since $A\cap L$ is closed in $L$,
$B\cap f^{-1}(A)$ is closed in $B$. Removing this closed set
from the interior of $B$ gives an open neighbourhood of the point
inside $f^{-1}(U\setminus A)$.

Thus $f^{-1}(U\setminus A)$ is open for every such map, and
compact generation gives the conclusion. $\blacksquare$

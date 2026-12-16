---
name: 'Compact generation of open subspaces'
kind: general
concerns: {properties: [k2-space]}
status: lean
lean: TopologyByExample.CompactTests.generated_open
---
## Statement

Every open subspace of a [$k_2$-space](../properties/k2-space.md) is a $k_2$-space.

## Proof

Let $Y$ be open in $X$ and let $A\subseteq Y$ pull back to an open set
along every continuous map into $Y$ from a compact Hausdorff space.
Given a continuous map $f:K\to X$ from such a space, $f^{-1}(Y)$ is
locally compact Hausdorff and hence [compactly generated](weakly-locally-compact-t2-implies-k2-space.md).
Apply the test to maps into $f^{-1}(Y)$ followed by the restriction of
$f$. This proves $f^{-1}(A)$ open in $f^{-1}(Y)$ and thus in $K$.
Consequently $A$ is open in $X$. $\blacksquare$

---
name: "Compact Hausdorff tests on closed subspaces"
kind: general
concerns:
  properties: [k2-space]
status: lean
lean: TopologyByExample.CompactTests.generated_closed
---
## Statement

A closed subspace of a [$k_2$-space](../properties/k2-space.md)
is a $k_2$-space.

## Proof

Let $X$ be closed in a $k_2$-space $Y$ and let $A\subseteq X$ have
closed inverse image under every continuous map to $X$ from a
compact Hausdorff space. For any continuous map $f:K\to Y$ from
such a space, $f^{-1}(X)$ is again compact Hausdorff. Restricting
$f$ to it shows that $f^{-1}(A)$ is closed in $f^{-1}(X)$, hence
in $K$. The test in $Y$ yields closedness of $A$ in $Y$ and
therefore in $X$. $\blacksquare$

---
name: Subspaces of R₀ spaces are R₀
kind: general
status: lean
lean: Topology.IsInducing.r0Space
concerns:
  properties: [r0]
---
## Statement

Let $f : Y \to X$ be a map such that the open sets of $Y$ are exactly the preimages $f^{-1}(U)$ of the open sets $U$ of $X$; for instance the inclusion of a subspace. Then the closed sets of $Y$ are exactly the preimages of the closed sets of $X$, and $f$ is continuous. If $X$ is [R₀](../properties/r0.md), then so is $Y$.

## Proof

Let $y \in \overline{\{y'\}}$ in $Y$. Since $f$ is continuous, $f(y) \in \overline{\{f(y')\}}$, so $f(y') \in \overline{\{f(y)\}}$. Every open neighbourhood of $y'$ in $Y$ is $f^{-1}(U)$ with $U$ open and $f(y') \in U$; then $f(y) \in U$, so $y \in f^{-1}(U)$. Hence $y' \in \overline{\{y\}}$. $\blacksquare$

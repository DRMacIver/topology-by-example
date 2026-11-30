---
name: Subspaces of T₀ spaces are T₀
kind: general
status: lean
lean: Topology.IsEmbedding.t0Space
concerns:
  properties: [t0]
---
## Statement

Let $f : Y \to X$ be an *embedding*: an injective map such that the open sets of $Y$ are exactly the preimages $f^{-1}(U)$ of the open sets $U$ of $X$ (equivalently, a homeomorphism of $Y$ onto the subspace $f(Y)$). In particular the inclusion of a subspace is an embedding. If $X$ is [T₀](../properties/t0.md), then so is $Y$.

## Proof

Let $y \ne y'$ in $Y$. Then $f(y) \ne f(y')$, so some open set $U$ of $X$ contains exactly one of $f(y)$ and $f(y')$, and the open set $f^{-1}(U)$ contains exactly one of $y$ and $y'$. $\blacksquare$

---
name: Subspaces of T₁ spaces are T₁
kind: general
status: lean
lean: Topology.IsEmbedding.t1Space
concerns:
  properties: [t1]
---
## Statement

Let $f : Y \to X$ be an *embedding*: an injective map such that the open sets of $Y$ are exactly the preimages $f^{-1}(U)$ of the open sets $U$ of $X$ (equivalently, a homeomorphism of $Y$ onto the subspace $f(Y)$). In particular the inclusion of a subspace is an embedding. If $X$ is [T₁](../properties/t1.md), then so is $Y$.

## Proof

Let $y \in Y$. Since $f$ is injective, $\{y\} = f^{-1}(\{f(y)\})$, the preimage of a closed set under a continuous map, so it is closed. $\blacksquare$

---
name: Subspaces of Hausdorff spaces are Hausdorff
kind: general
status: lean
lean: Topology.IsEmbedding.t2Space
concerns:
  properties: [t2]
---
## Statement

Let $f : Y \to X$ be an *embedding*: an injective map such that the open sets of $Y$ are exactly the preimages $f^{-1}(U)$ of the open sets $U$ of $X$ (equivalently, a homeomorphism of $Y$ onto the subspace $f(Y)$). In particular the inclusion of a subspace is an embedding. If $X$ is Hausdorff, then so is $Y$.

## Proof

Let $y \ne y'$ in $Y$. Then $f(y) \ne f(y')$ have disjoint open neighbourhoods $U$ and $V$ in $X$, and $f^{-1}(U)$ and $f^{-1}(V)$ are disjoint open neighbourhoods of $y$ and $y'$. $\blacksquare$

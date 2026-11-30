---
name: Subspaces of Urysohn spaces are Urysohn
kind: general
status: lean
lean: Topology.IsEmbedding.t25Space
concerns:
  properties: [urysohn]
---
## Statement

Let $f : Y \to X$ be an *embedding*: an injective map such that the open sets of $Y$ are exactly the preimages $f^{-1}(U)$ of the open sets $U$ of $X$ (equivalently, a homeomorphism of $Y$ onto the subspace $f(Y)$). In particular the inclusion of a subspace is an embedding. If $X$ is [Urysohn](../properties/urysohn.md), then so is $Y$.

## Proof

Let $y \ne y'$ in $Y$. Then $f(y) \ne f(y')$ have open neighbourhoods $U$ and $V$ in $X$ with $\overline{U} \cap \overline{V} = \emptyset$. The sets $f^{-1}(U)$ and $f^{-1}(V)$ are open neighbourhoods of $y$ and $y'$, and since $f$ is continuous their closures lie in the closed sets $f^{-1}(\overline{U})$ and $f^{-1}(\overline{V})$, which are disjoint. $\blacksquare$

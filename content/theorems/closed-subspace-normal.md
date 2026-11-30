---
name: Closed subspaces of normal spaces are normal
kind: general
status: lean
lean: Topology.IsClosedEmbedding.normalSpace
concerns:
  properties: [normal]
---
## Statement

Let $f : Y \to X$ be a *closed embedding*: an embedding (an injective map such that the open sets of $Y$ are exactly the preimages of the open sets of $X$) whose image $f(Y)$ is closed in $X$; for instance the inclusion of a closed subspace. If $X$ is [normal](../properties/normal.md), then so is $Y$.

## Proof

Let $A$ and $B$ be disjoint closed sets of $Y$. Then $A = f^{-1}(C)$ with $C$ closed in $X$, so $f(A) = C \cap f(Y)$ is closed in $X$, as $f(Y)$ is closed; likewise $f(B)$ is closed. Since $f$ is injective, $f(A)$ and $f(B)$ are disjoint. Disjoint open sets $U \supseteq f(A)$ and $V \supseteq f(B)$ of $X$ give disjoint open sets $f^{-1}(U) \supseteq A$ and $f^{-1}(V) \supseteq B$. $\blacksquare$

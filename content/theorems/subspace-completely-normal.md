---
name: Subspaces of completely normal spaces are completely normal
kind: general
status: lean
lean: Topology.IsInducing.completelyNormalSpace
concerns:
  properties: [completely-normal]
---
## Statement

Let $f : Y \to X$ be a map such that the open sets of $Y$ are exactly the preimages $f^{-1}(U)$ of the open sets $U$ of $X$; for instance the inclusion of a subspace. Then the closed sets of $Y$ are exactly the preimages of the closed sets of $X$, and $f$ is continuous. If $X$ is [completely normal](../properties/completely-normal.md), then so is $Y$.

## Proof

Let $A, B \subseteq Y$ be separated. We show that $f(A)$ and $f(B)$ are separated in $X$. Suppose that $f(b) \in \overline{f(A)}$ with $b \in B$. Every open neighbourhood of $b$ is $f^{-1}(U)$ with $U$ an open neighbourhood of $f(b)$; such $U$ meets $f(A)$, so $f^{-1}(U)$ meets $A$. Hence $b \in \overline{A} \cap B = \emptyset$, which is impossible. So $\overline{f(A)} \cap f(B) = \emptyset$, and likewise $f(A) \cap \overline{f(B)} = \emptyset$. If $U \supseteq f(A)$ and $V \supseteq f(B)$ are disjoint open sets, then $f^{-1}(U)$ and $f^{-1}(V)$ are disjoint open sets containing $A$ and $B$. $\blacksquare$

---
name: Closed continuous images of perfectly normal spaces
kind: general
status: lean
lean: TopologyByExample.perfectlyNormalSpace_of_isClosedMap
concerns:
  properties: [perfectly-normal]
---
## Statement

Let $f:X\to Y$ be a closed continuous surjection. If $X$ is [perfectly normal](../properties/perfectly-normal.md), then so is $Y$.

## Proof

For an open set $U\subseteq X$ put $U^*=Y\setminus f(X\setminus U)$. Since $f$ is closed, $U^*$ is open. If $A\subseteq Y$ and $f^{-1}(A)\subseteq U$, then $A\subseteq U^*$. Conversely, $f^{-1}(U^*)\subseteq U$.

*Normality.* Let $A$ and $B$ be disjoint closed subsets of $Y$. Their preimages are disjoint closed subsets of $X$, so they lie in disjoint open sets $U$ and $V$. Then $A\subseteq U^*$ and $B\subseteq V^*$. The sets $f^{-1}(U^*)\subseteq U$ and $f^{-1}(V^*)\subseteq V$ are disjoint. As $f$ is surjective, $U^*$ and $V^*$ are disjoint.

*Closed sets are $G_\delta$ sets.* Let $C\subseteq Y$ be closed. Since $X$ is perfectly normal, $f^{-1}(C)=\bigcap_{n\in\mathbb N}U_n$ with each $U_n$ open. Then $C\subseteq U_n^*$ for every $n$. Let $y\in\bigcap_n U_n^*$ and choose $x\in X$ with $f(x)=y$. Then $x\in f^{-1}(U_n^*)\subseteq U_n$ for every $n$, so $x\in f^{-1}(C)$ and $y\in C$. Hence $C=\bigcap_n U_n^*$. $\blacksquare$

---
name: Closed subspaces of metacompact spaces are metacompact
kind: general
status: lean
lean: Topology.IsClosedEmbedding.metacompactSpace
concerns:
  properties: [metacompact]
---
## Statement

Let $e\colon X\to Y$ be a closed embedding. If $Y$ is [metacompact](../properties/metacompact.md), then so is $X$.

## Proof

Let $\mathcal U$ be an open cover of $X$. For each $U\in\mathcal U$ choose an open set $W_U\subseteq Y$ with $e^{-1}(W_U)=U$. The set $Y\setminus e(X)$ and the sets $W_U$ form an open cover of $Y$. Let $\mathcal V$ be a point-finite open refinement of it. The nonempty sets $e^{-1}(V)$ with $V\in\mathcal V$ form an open cover of $X$. If $e^{-1}(V)$ is not empty, then $V$ is contained in some $W_U$, and so $e^{-1}(V)\subseteq U$. A point $x$ lies in $e^{-1}(V)$ only if $e(x)\in V$, and this holds for only finitely many $V$. So this cover is a point-finite open refinement of $\mathcal U$. $\blacksquare$

---
name: Closed subspaces of countably paracompact spaces are countably paracompact
kind: general
status: lean
lean: Topology.IsClosedEmbedding.countablyParacompactSpace
concerns:
  properties: [countably-paracompact]
---
## Statement

Let $f : X \to Y$ be a closed embedding. If $Y$ is [countably paracompact](../properties/countably-paracompact.md), then $X$ is countably paracompact.

## Proof

Let $\mathcal{U}$ be a countable open cover of $X$. For each $U \in \mathcal{U}$, choose an open set $W_U \subseteq Y$ with $f^{-1}(W_U) = U$. Because $f(X)$ is closed in $Y$, the family $\{Y \setminus f(X)\} \cup \{W_U : U \in \mathcal{U}\}$ is a countable open cover of $Y$. Let $\mathcal{V}$ be a locally finite open refinement of this cover in $Y$.

Consider the family of nonempty sets $f^{-1}(V)$ ($V \in \mathcal{V}$). These sets are open in $X$ and cover $X$. Any $V \in \mathcal{V}$ contained in $Y \setminus f(X)$ has empty preimage; every other $V \in \mathcal{V}$ is contained in some $W_U$, so $f^{-1}(V) \subseteq U$. Finally, for any $x \in X$, choose an open neighbourhood $N$ of $f(x)$ in $Y$ meeting only finitely many members of $\mathcal{V}$; then $f^{-1}(N)$ is an open neighbourhood of $x$ in $X$ meeting only finitely many of the sets $f^{-1}(V)$. Thus they form a locally finite open refinement of $\mathcal{U}$. $\blacksquare$

---
name: Proper inverse images preserve countable compactness
kind: general
status: lean
lean: TopologyByExample.isCountablyCompact_preimage_of_isProperMap
concerns:
  properties: [countably-compact]
---
## Statement

If $f : X \to Y$ is a proper map and $A \subseteq Y$ is
[countably compact](../properties/countably-compact.md), then $f^{-1}(A)$ is
countably compact. Here a map is *proper* if it is continuous, closed, and has
compact fibres.

## Proof

Let $\mathcal{U}$ be a countable family of open subsets of $X$ covering
$f^{-1}(A)$. If $\mathcal{U}$ is finite, it is already a finite subcover.
Otherwise enumerate $\mathcal{U}$ as $U_0, U_1, \dots$ and set
$W_n = \bigcup_{k=0}^n U_k$ for each $n \in \mathbb{N}$. For each $n$, define
$$
V_n = Y \setminus f(X \setminus W_n) = \{y \in Y : f^{-1}(\{y\}) \subseteq W_n\}.
$$
Because $X \setminus W_n$ is closed and $f$ is a closed map, each $V_n$ is open
in $Y$. Moreover $V_0 \subseteq V_1 \subseteq \cdots$.

The family $\{V_n : n \in \mathbb{N}\}$ covers $A$: for each $y \in A$, the
fibre $f^{-1}(\{y\})$ is compact and contained in $f^{-1}(A) \subseteq \bigcup_{k \in \mathbb{N}} U_k$,
so finitely many $U_k$ cover $f^{-1}(\{y\})$; choosing $n$ larger than their
indices gives $f^{-1}(\{y\}) \subseteq W_n$, hence $y \in V_n$.

Since $A$ is countably compact, finitely many of the open sets $V_n$ cover $A$.
Because the sequence $(V_n)$ is increasing, there exists $N \in \mathbb{N}$
such that $A \subseteq V_N$ (taking $N = 0$ if $A$ is empty). Then
$f^{-1}(A) \subseteq f^{-1}(V_N) \subseteq W_N = \bigcup_{k=0}^N U_k$, so
$\{U_0, \dots, U_N\}$ is a finite subcover of $f^{-1}(A)$. Thus $f^{-1}(A)$ is
countably compact. $\blacksquare$

---
value: true
status: lean
lean: TopologyByExample.SierpinskiCircle.locallyPathConnectedSpace
---
## Proof

Because $S^1$ is [locally injectively path connected](../circle/locally-injectively-path-connected.md), it is locally path connected (since [locally injectively path connected spaces are locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md)). We show that every point $p \in X$ has a neighbourhood base of path-connected sets.

*Point in $\iota(S^1)$.* Suppose $p = \iota(z)$ with $z \in S^1$, and let $W$ be an open neighbourhood of $p$ in $X$. Because $\iota^{-1}(W)$ is an open neighbourhood of $z$ in $S^1$, there is a path-connected neighbourhood $V \subseteq \iota^{-1}(W)$ of $z$ in $S^1$. Since $\iota : S^1 \to X$ is an open embedding, $\iota(V)$ is a path-connected neighbourhood of $p$ contained in $W$.

*The point $d$.* Let $W$ be an open neighbourhood of $d$ in $X$. Then $\iota(-1) \in W$, so $\iota^{-1}(W)$ is an open neighbourhood of $-1$ in $S^1$. Choose a path-connected neighbourhood $V \subseteq \iota^{-1}(W)$ of $-1$ in $S^1$. Because $\pi : X \to S^1$ is continuous with $\pi(d) = -1$, the preimage $\pi^{-1}(V) = \{d\} \cup \iota(V)$ is a neighbourhood of $d$ contained in $W$.

We show that $\pi^{-1}(V)$ is path connected. Define $\sigma : I \to \pi^{-1}(V)$ by $\sigma(0) = d$ and $\sigma(t) = \iota(-1)$ for $t \in (0, 1]$. For any open set $U \subseteq X$, if $d \in U$ then $\iota(-1) \in U$ and $\sigma^{-1}(U) = I$; if $d \notin U$ and $\iota(-1) \in U$, then $\sigma^{-1}(U) = (0, 1]$; if neither lies in $U$, then $\sigma^{-1}(U) = \emptyset$. All three are open in $I$, so $\sigma$ is a path in $\pi^{-1}(V)$ from $d$ to $\iota(-1)$. Every point $\iota(z) \in \iota(V)$ is joined to $\iota(-1)$ inside $\iota(V) \subseteq \pi^{-1}(V)$ because $V$ is path connected. Concatenating with $\sigma$ joins every point of $\pi^{-1}(V)$ to $d$ within $\pi^{-1}(V)$. $\blacksquare$

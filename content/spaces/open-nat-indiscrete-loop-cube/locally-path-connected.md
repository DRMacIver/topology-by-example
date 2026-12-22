---
value: true
status: lean
lean: TopologyByExample.OpenNatIndiscreteLoopCube.locallyPathConnectedSpace
---
## Proof

Because the continuum cube is [locally injectively path connected](../continuum-cube/locally-injectively-path-connected.md), it is locally path connected (since [locally injectively path connected spaces are locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md)), so $B$ is locally path connected (since [the indiscrete loop blow-up preserves local path connectedness](../../theorems/indiscrete-loop-blowup-locally-path-connected.md)). We show that every point $p \in Y$ has a neighbourhood base of path-connected sets.

*Point in $\iota_1(B)$.* Suppose $p = \iota_1(x)$ with $x \in B$, and let $W$ be an open neighbourhood of $p$ in $Y$. Since $\iota_1^{-1}(W)$ is an open neighbourhood of $x$ in $B$, there is a path-connected neighbourhood $V \subseteq \iota_1^{-1}(W)$ of $x$ in $B$. Since $\iota_1 : B \to Y$ is an open embedding, $\iota_1(V)$ is a path-connected neighbourhood of $p$ contained in $W$.

*Point in $\iota_2(\mathbb{N})$.* Suppose $p = \iota_2(n)$ with $n \in \mathbb{N}$, and let $W$ be an open neighbourhood of $p$ in $Y$. By definition of the topology on $Y$, $U_n = \iota_1(B) \cup \iota_2(\{0, \dots, n\})$ is an open neighbourhood of $p$ contained in $W$. For every $z \in U_n$, the map $\sigma : I \to U_n$ given by $\sigma(t) = z$ for $t < 1$ and $\sigma(1) = \iota_2(n)$ is continuous (every open neighbourhood of $\iota_2(n)$ contains $U_n$, so $\sigma^{-1}(V)$ is $I$, $[0, 1)$, or $\emptyset$ for every open $V \subseteq Y$) and joins $z$ to $\iota_2(n)$ inside $U_n$. Hence $U_n$ is path connected. $\blacksquare$

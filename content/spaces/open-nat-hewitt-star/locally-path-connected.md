---
value: true
status: lean
lean: TopologyByExample.OpenNatHewittStar.locallyPathConnectedSpace
---
## Proof

We show that every point $p \in Y$ has a neighbourhood base of path-connected sets.

*Point in $\iota_1(B)$.* Suppose $p = \iota_1(x)$ with $x \in B$, and let $W$ be an open neighbourhood of $p$ in $Y$. Because $B$ is [locally path connected](../hewitt-star-doubled-circle/locally-path-connected.md) and $\iota_1^{-1}(W)$ is an open neighbourhood of $x$ in $B$, there is a path-connected neighbourhood $V \subseteq \iota_1^{-1}(W)$ of $x$ in $B$. Since $\iota_1 : B \to Y$ is an open embedding, $\iota_1(V)$ is a path-connected neighbourhood of $p$ contained in $W$.

*Point in $\iota_2(\mathbb{N})$.* Suppose $p = \iota_2(n)$ with $n \in \mathbb{N}$, and let $W$ be an open neighbourhood of $p$ in $Y$. By definition of the topology on $Y$, $U_n = \iota_1(B) \cup \iota_2(\{0, \dots, n\})$ is an open neighbourhood of $p$ contained in $W$. For every $z \in U_n$, define $\sigma : I \to U_n$ by $\sigma(t) = z$ for $t < 1$ and $\sigma(1) = \iota_2(n)$. Every open neighbourhood of $\iota_2(n)$ in $Y$ contains $U_n$, so for any open $V \subseteq Y$ the preimage $\sigma^{-1}(V)$ is $I$ if $\iota_2(n) \in V$, $[0, 1)$ if $\iota_2(n) \notin V$ and $z \in V$, and $\emptyset$ otherwise; all three are open in $I$. Thus $\sigma$ joins $z$ to $\iota_2(n)$ inside $U_n$, so $U_n$ is path connected. $\blacksquare$

---
value: true
status: lean
lean: TopologyByExample.ReverseNatExtensionBernstein.locallyConnectedSpace
---
## Proof

We show that every point $p \in Y$ has a neighbourhood base of connected open sets.

*Point in $\iota_1(X)$.* Suppose $p = \iota_1(x)$ with $x \in X$ and let $W$ be an open neighbourhood of $p$ in $Y$. Because $X$ is [locally connected](../bernstein-connected-set/locally-connected.md) and $\iota_1^{-1}(W)$ is an open neighbourhood of $x$ in $X$, there is a connected open neighbourhood $U \subseteq \iota_1^{-1}(W)$ of $x$ in $X$. Because $\iota_1 : X \to Y$ is an open embedding, $\iota_1(U)$ is a connected open neighbourhood of $p$ contained in $W$.

*Point in $\iota_2(\mathbb{N})$.* Suppose $p = \iota_2(n)$ with $n \in \mathbb{N}$ and let $W$ be an open neighbourhood of $p$ in $Y$. Because $\iota_2^{-1}(W)$ is downward closed in $\mathbb{N}$ and $\iota_1(X) \subseteq W$, we have $U_n = \iota_1(X) \cup \iota_2(\{0, \dots, n\}) \subseteq W$. The set $U_n$ is an open neighbourhood of $p$. Moreover, every open neighbourhood of $\iota_2(n)$ in $Y$ contains $U_n$, so $\iota_2(n)$ lies in the closure in $U_n$ of every singleton in $U_n$. Hence $U_n$ is not the union of two disjoint nonempty sets open in $U_n$, so $U_n$ is connected. $\blacksquare$

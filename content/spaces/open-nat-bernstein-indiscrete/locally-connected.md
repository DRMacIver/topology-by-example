---
value: true
status: lean
lean: TopologyByExample.OpenNatBernsteinIndiscrete.locallyConnectedSpace
---
## Proof

Because $A$ is [locally connected](../bernstein-connected-set/locally-connected.md) and the indiscrete space $P$ is locally connected, the product $B = A \times P$ is locally connected (by [the product of locally connected spaces is locally connected](../../theorems/product-locally-connected.md)). We show that every point $p \in Y$ has a neighbourhood base of connected sets.

*Point in $\iota_1(B)$.* Suppose $p = \iota_1(x)$ with $x \in B$, and let $W$ be an open neighbourhood of $p$ in $Y$. Since $\iota_1^{-1}(W)$ is an open neighbourhood of $x$ in $B$, there is a connected neighbourhood $V \subseteq \iota_1^{-1}(W)$ of $x$ in $B$. Since $\iota_1 : B \to Y$ is an open embedding, $\iota_1(V)$ is a connected neighbourhood of $p$ contained in $W$.

*Point in $\iota_2(\mathbb{N})$.* Suppose $p = \iota_2(n)$ with $n \in \mathbb{N}$, and let $W$ be an open neighbourhood of $p$ in $Y$. By definition of the topology on $Y$, $U_n = \iota_1(B) \cup \iota_2(\{0, \dots, n\})$ is an open neighbourhood of $p$ contained in $W$. Every open neighbourhood of $\iota_2(n)$ in $Y$ contains $U_n$, so $\iota_2(n)$ lies in the closure in $U_n$ of every singleton in $U_n$. Hence $U_n$ is not the union of two disjoint nonempty sets open in $U_n$, so $U_n$ is connected. $\blacksquare$

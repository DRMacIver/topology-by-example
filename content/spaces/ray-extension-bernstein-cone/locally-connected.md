---
value: true
status: lean
lean: TopologyByExample.RayExtensionBernsteinCone.locallyConnectedSpace
---
## Proof

We show that every point $p \in Y$ has a neighbourhood base of connected open sets.

*Point in $\iota_1(X)$.* Suppose $p = \iota_1(x)$ with $x \in X$ and let $W$ be an open neighbourhood of $p$ in $Y$. Because $A$ is [locally connected](../bernstein-connected-set/locally-connected.md), the cone $X = C_u(A)$ is locally connected (by [the uniform-height cone preserves local connectedness](../../theorems/uniform-cone-locally-connected.md)). Since $\iota_1^{-1}(W)$ is an open neighbourhood of $x$ in $X$, there is a connected open neighbourhood $U \subseteq \iota_1^{-1}(W)$ of $x$ in $X$. Because $\iota_1 : X \to Y$ is an open embedding, $\iota_1(U)$ is a connected open neighbourhood of $p$ contained in $W$.

*Point in $\iota_2(\mathbb{R})$.* Suppose $p = \iota_2(r)$ with $r \in \mathbb{R}$ and let $W$ be an open neighbourhood of $p$ in $Y$. By definition of the topology on $Y$, there exists $a < r$ such that $R_a = \iota_1(X) \cup \iota_2((a, \infty)) \subseteq W$. The set $R_a$ is an open neighbourhood of $p$. Moreover, for any two points $y, z \in R_a$, the closures $\overline{\{y\}} \cap R_a$ and $\overline{\{z\}} \cap R_a$ meet in $R_a$: choose $s \in (a, \infty)$ strictly below every real coordinate appearing among $y$ and $z$; then $\iota_2(s) \in R_a$ lies in the closure of both $\{y\}$ and $\{z\}$. Hence $R_a$ is not the union of two disjoint nonempty sets open in $R_a$, so $R_a$ is connected. $\blacksquare$

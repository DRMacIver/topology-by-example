---
value: true
status: lean
lean: TopologyByExample.RayExtensionRudinArc.locallyInjectivelyPathConnectedSpace
---
## Proof

Because $X$ is [Hausdorff](../rudin-arc-space/t2.md) and [locally path connected](../rudin-arc-space/locally-path-connected.md), $X$ is locally injectively path connected (since [Hausdorff locally path-connected spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md)); as $X$ is also [connected](../rudin-arc-space/connected.md), $X$ is injectively path connected (since [connected locally injectively path connected Hausdorff spaces are injectively path connected](../../theorems/connected-locally-injectively-path-connected-hausdorff-implies-injectively-path-connected.md)). We show that every point $p \in Y$ has a neighbourhood base of injectively path connected open sets.

*Point in $\iota_1(X)$.* Suppose $p = \iota_1(x)$ with $x \in X$ and let $W$ be an open neighbourhood of $p$ in $Y$. Since $\iota_1^{-1}(W)$ is an open neighbourhood of $x$ in $X$ and $X$ is locally injectively path connected, there is an injectively path connected open neighbourhood $U \subseteq \iota_1^{-1}(W)$ of $x$ in $X$. Because $\iota_1 : X \to Y$ is an open embedding, $\iota_1(U)$ is an injectively path connected open neighbourhood of $p$ contained in $W$.

*Point in $\iota_2(\mathbb{R})$.* Suppose $p = \iota_2(r)$ with $r \in \mathbb{R}$ and let $W$ be an open neighbourhood of $p$ in $Y$. Choose $a < r$ such that $R_a = \iota_1(X) \cup \iota_2((a, \infty)) \subseteq W$. Then $R_a$ is an open neighbourhood of $p$, and we show that $R_a$ is injectively path connected. Let $y, z \in R_a$ be distinct points.
- If $y = \iota_1(x_1)$ and $z = \iota_1(x_2)$, an injective continuous map $\alpha : I \to X$ from $x_1$ to $x_2$ composes with $\iota_1$ to give an injective path in $R_a$ from $y$ to $z$.
- If $y = \iota_2(r_1)$ and $z = \iota_2(r_2)$ with $r_1, r_2 > a$, then $t \mapsto \iota_2((1 - t)r_1 + tr_2)$ is an injective continuous map from $I$ into $R_a$ joining $y$ to $z$, because $(1 - t)r_1 + tr_2 > a$ for all $t \in I$ and preimages of open rays $R_b$ are open in $I$.
- If $y = \iota_1(x)$ and $z = \iota_2(s)$ with $s > a$, pick $x' \in X \setminus \{x\}$ (which exists since $X$ is nontrivial) and an injective continuous map $\alpha : I \to X$ with $\alpha(0) = x$ and $\alpha(1) = x'$. Define $\gamma : I \to R_a$ by $\gamma(t) = \iota_1(\alpha(t))$ for $t < 1$ and $\gamma(1) = \iota_2(s)$. Then $\gamma$ is injective, maps $I$ into $R_a$, joins $y$ to $z$, and is continuous because $\gamma^{-1}(\iota_1(U)) = \alpha^{-1}(U) \cap [0, 1)$ for open $U \subseteq X$ while for any open set $V \subseteq Y$ meeting $\iota_2(\mathbb{R})$ we have $\iota_1(X) \subseteq V$ and so $\gamma^{-1}(V)$ is either $I$ or $[0, 1)$. Reversing the parameter handles $y = \iota_2(s)$ and $z = \iota_1(x)$.

Thus $R_a$ is an injectively path connected open neighbourhood of $p$ contained in $W$, so $Y$ is locally injectively path connected. $\blacksquare$

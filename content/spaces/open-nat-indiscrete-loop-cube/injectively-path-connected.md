---
value: true
status: lean
lean: TopologyByExample.OpenNatIndiscreteLoopCube.injectivelyPathConnectedSpace
---
## Proof

Because the continuum cube is [injectively path connected](../continuum-cube/injectively-path-connected.md) and has a closed point, its indiscrete loop blow-up $B$ is injectively path connected (since [the indiscrete loop blow-up preserves injective path connectedness](../../theorems/indiscrete-loop-blowup-injectively-path-connected.md)) and has at least two points. Let $p, q \in Y$ be distinct points; we construct an injective continuous map $\gamma : I \to Y$ with $\gamma(0) = p$ and $\gamma(1) = q$.

*Both points in $\iota_1(B)$.* Write $p = \iota_1(x)$ and $q = \iota_1(y)$ with $x \ne y$ in $B$. Choose an injective continuous map $\alpha : I \to B$ from $x$ to $y$; then $\iota_1 \circ \alpha : I \to Y$ is an injective continuous map joining $p$ to $q$.

*One point in $\iota_1(B)$ and one in $\iota_2(\mathbb{N})$.* Suppose $p = \iota_1(x)$ and $q = \iota_2(n)$. Pick $x' \in B \setminus \{x\}$ and an injective continuous map $\alpha : I \to B$ with $\alpha(0) = x$ and $\alpha(1) = x'$. Define $\gamma : I \to Y$ by $\gamma(t) = \iota_1(\alpha(t))$ for $t < 1$ and $\gamma(1) = \iota_2(n)$. This map is injective and satisfies $\gamma(0) = p$ and $\gamma(1) = q$. For any open $U \subseteq B$, $\gamma^{-1}(\iota_1(U)) = [0, 1) \cap \alpha^{-1}(U)$ is open in $I$. For any open $W \subseteq Y$ meeting $\iota_2(\mathbb{N})$, we have $\iota_1(B) \subseteq W$, so $\gamma^{-1}(W)$ is $I$ if $\iota_2(n) \in W$ and $[0, 1)$ otherwise; both are open in $I$. Hence $\gamma$ is continuous. If instead $p = \iota_2(n)$ and $q = \iota_1(x)$, reversing the parameter via $t \mapsto \gamma(1 - t)$ gives an injective continuous map from $p$ to $q$.

*Both points in $\iota_2(\mathbb{N})$.* Write $p = \iota_2(m)$ and $q = \iota_2(n)$ with $m \ne n$. Pick distinct points $x_1, x_2 \in B$ and an injective continuous map $\alpha : I \to B$ from $x_1$ to $x_2$. Define $\gamma : I \to Y$ by $\gamma(0) = \iota_2(m)$, $\gamma(1) = \iota_2(n)$, and $\gamma(t) = \iota_1(\alpha(t))$ for $t \in (0, 1)$. Then $\gamma$ is injective, joins $p$ to $q$, and is continuous: for any open $U \subseteq B$, $\gamma^{-1}(\iota_1(U)) = (0, 1) \cap \alpha^{-1}(U)$ is open in $I$, while for any open $W \subseteq Y$ meeting $\iota_2(\mathbb{N})$ we have $\iota_1(B) \subseteq W$, so $\gamma^{-1}(W)$ is one of $(0, 1)$, $[0, 1)$, $(0, 1]$, or $I$, all open in $I$. $\blacksquare$

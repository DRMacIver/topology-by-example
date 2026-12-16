---
value: true
status: lean
lean: TopologyByExample.HewittStarIndiscreteLoop.injectivelyPathConnectedSpace
---
Let $x, y \in X$ be distinct. We construct an injective continuous path in $X$ from $x$ to $y$.

*Case 1: $\{x, y\} = \{\iota(1), \omega\}$.* Define $\gamma : [0, 1] \to X$ by $\gamma(0) = \iota(1)$, $\gamma(1) = \omega$, and $\gamma(t) = \iota(e^{2\pi i t})$ for $t \in (0, 1)$. Then $p \circ \gamma(t) = \iota(e^{2\pi i t})$ for all $t \in [0, 1]$, which is continuous into $H$; by the universal property of the initial topology on $X$, $\gamma$ is continuous. Since $t \mapsto e^{2\pi i t}$ is injective on $(0, 1)$ and avoids $1$, $\gamma$ is injective. Reversing $\gamma$ handles the direction from $\omega$ to $\iota(1)$.

*Case 2: $p(x) \ne p(y)$.* Since the inclusion $s : H \hookrightarrow X$ ($s(z) = z$) is continuous and injective, and the modified section $s_\omega : H \to X$ that agrees with $s$ off $\iota(1)$ and sends $\iota(1) \mapsto \omega$ is also continuous and injective (as $p \circ s_\omega = \mathrm{id}_H$), it suffices to find an injective continuous path in $H$ from $p(x)$ to $p(y)$ and lift it via $s$ (or via $s_\omega$ if one endpoint is $\omega$, since at most one of $x, y$ lies in $p^{-1}(\{\iota(1)\})$).

To join any two distinct points $u, v \in H$ by an injective continuous path in $H$:
- For any $z \in A$, each index $i_m = \Gamma^{-1}(m, z)$ ($m \in \{0, 1, 2\}$) gives a continuous map $c_{i_m} : T \to H$ that is injective on $T$ (as $z \ne \iota(-1)$) and whose interior $c_{i_m}(T \setminus \{a^-, a^+\})$ meets $\iota(S^1)$ nowhere and is disjoint from all other corkscrew interiors. Since the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md) $T$ is [injectively path connected](../../properties/injectively-path-connected.md), there is an injective path in $c_{i_m}(T)$ from $z$ to $\iota(-1)$.
- Because each $z \in A$ has three copies $m \in \{0, 1, 2\}$, for any $u, v \in A$ we can pick copies $i_u$ for $u$ and $i_v$ for $v$ such that $u$ does not lie in $c_{i_v}(T)$, $v$ does not lie in $c_{i_u}(T)$, and $i_u \ne i_v$. Concatenating the injective path $u \to \iota(-1)$ in $c_{i_u}(T)$ with the reversed injective path $\iota(-1) \to v$ in $c_{i_v}(T)$ gives an injective path in $H$ from $u$ to $v$.
- If $u = \iota(1)$ and $v = \iota(-1)$, the upper semicircle $t \mapsto \iota(e^{\pi i t})$ ($t \in [0, 1]$) is an injective path in $\iota(S^1) \subseteq H$.
- If $u = \iota(1)$ and $v \in A$, choose a copy $i_v$ for $v$ whose interior avoids $u$ (automatic since $u \in \iota(S^1)$) and avoids $\iota(S^1)$; concatenating the upper semicircle $\iota(1) \to \iota(-1)$ with the reversed injective path $\iota(-1) \to v$ in $c_{i_v}(T)$ (or going directly along the upper or lower semicircle if $v \in \iota(S^1)$) gives an injective path in $H$.
- If $u = \iota(-1)$ and $v \in A$, a single injective path along a corkscrew from $\iota(-1)$ to $v$ suffices.

Reversing paths handles the symmetric cases. Thus $X$ is injectively path connected. $\blacksquare$

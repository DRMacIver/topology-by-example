---
value: true
status: lean
lean: TopologyByExample.HewittStarDoubledCircle.injectivelyPathConnectedSpace
---
Let $x, y \in X$ be distinct. Because the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md) is [injectively path connected](../../properties/injectively-path-connected.md), there exist injective paths $p_{\uparrow} : I \to T$ from $a^-$ to $a^+$ and $p_{\downarrow} : I \to T$ from $a^+$ to $a^-$.

*Clean copy indices.* Call an index $i \in J$ *clean* for a point $w \in X$ if $w$ is not of the form $(i, k, u)$ for any $(k, u) \in \mathbb{Z} \times N$. Each point $w \in X$ fails to be clean for at most one index $i \in J$. Consequently, for any $v \in X \setminus \{z_0\}$ and any two points $a, b \in X$, at least one of the three distinct indices $\Gamma^{-1}(0, v), \Gamma^{-1}(1, v), \Gamma^{-1}(2, v) \in J$ is clean for both $a$ and $b$. Whenever $i \in J$ is clean for $x_i$, the map $c_i : T \to X$ is injective: $c_i(a^+) = x_i \ne z_0 = c_i(a^-)$, no ordinary point $(i, k, u)$ equals $z_0 \in B$, and cleanliness prevents any $(i, k, u)$ from equalling $x_i$.

*Case $x = z_0$ or $y = z_0$.* If $x = z_0$ (so $y \ne z_0$), choose $i \in J$ with $x_i = y$ that is clean for $y$. Then $c_i$ is continuous and injective, so $c_i \circ p_{\uparrow}$ is an injective path in $X$ from $z_0$ to $y$. The case $y = z_0$ is symmetric using $p_{\downarrow}$.

*Case $x \ne z_0$ and $y \ne z_0$.* Choose $i_1 \in J$ with $x_{i_1} = x$ clean for both $x$ and $y$, and choose $i_2 \in J$ with $x_{i_2} = y$ clean for both $x$ and $y$. Because $x_{i_1} = x \ne y = x_{i_2}$, we have $i_1 \ne i_2$. Both $c_{i_1}$ and $c_{i_2}$ are continuous and injective, giving injective paths $q_1 = c_{i_1} \circ p_{\downarrow}$ from $x$ to $z_0$ and $q_2 = c_{i_2} \circ p_{\uparrow}$ from $z_0$ to $y$.

We check that $q_1(s) = q_2(t)$ implies $s = 1$ and $t = 0$. Comparing cases for $p_{\downarrow}(s)$ and $p_{\uparrow}(t)$ in $T$: two ordinary points have distinct copy indices $i_1 \ne i_2$ and cannot coincide; an ordinary point of copy $i_1$ cannot equal $z_0 \in B$ or $y$ (as $i_1$ is clean for $y$); an ordinary point of copy $i_2$ cannot equal $z_0 \in B$ or $x$ (as $i_2$ is clean for $x$); and $x, y, z_0$ are pairwise distinct. Thus $p_{\downarrow}(s) = a^- = p_{\downarrow}(1)$ and $p_{\uparrow}(t) = a^- = p_{\uparrow}(0)$, so injectivity of $p_{\downarrow}$ and $p_{\uparrow}$ gives $s = 1$ and $t = 0$.

Concatenating $q_1$ and $q_2$ therefore yields an injective path in $X$ from $x$ to $y$. Hence $X$ is injectively path connected. $\blacksquare$

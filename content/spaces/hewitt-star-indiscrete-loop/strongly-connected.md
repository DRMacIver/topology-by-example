---
value: true
status: lean
lean: TopologyByExample.HewittStarIndiscreteLoop.stronglyConnectedSpace
---
We first show that $H$ is strongly connected. Let $g : H \to \mathbb{R}$ be continuous. For every $x \in H \setminus \{\iota(1)\}$, either $x = \iota(-1)$ (so $g(x) = g(\iota(-1))$ trivially) or $x \in A$, in which case $i = \Gamma^{-1}(0, x) \in J$ gives a continuous map $c_i : T \to H$ with $c_i(a^+) = x$ and $c_i(a^-) = \iota(-1)$. Because every continuous real-valued function on the Bernstein–Niemytzki corkscrew [takes the same value at both ends](../bernstein-niemytzki-corkscrew/results/ideal-values.md), we have $g(x) = g(c_i(a^+)) = g(c_i(a^-)) = g(\iota(-1))$. Moreover, $1$ lies in the closure of $S^1 \setminus \{1\}$ in $S^1$, so by continuity of $\iota$, $\iota(1)$ lies in the closure of $H \setminus \{\iota(1)\}$ in $H$; hence $g(\iota(1)) = g(\iota(-1))$ as well. Thus $g$ is constant on $H$.

Now let $f : X \to \mathbb{R}$ be continuous. Define $s : H \to X$ by $s(x) = x$. Then $p \circ s = \mathrm{id}_H$, so $s$ is continuous (for every open $p^{-1}(V) \subseteq X$, $s^{-1}(p^{-1}(V)) = V$). Hence $f \circ s : H \to \mathbb{R}$ is continuous and therefore constant. Finally, $\iota(1)$ and $\omega$ have the same open neighbourhoods in $X$, so every continuous map from $X$ into the Hausdorff space $\mathbb{R}$ takes the same value at $\iota(1)$ and $\omega$: $f(\omega) = f(\iota(1)) = (f \circ s)(\iota(1))$. Therefore $f$ is constant on $X$, and $X$ is strongly connected. $\blacksquare$

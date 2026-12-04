---
value: true
status: lean
lean: TopologyByExample.HewittStarIndiscreteTail.stronglyConnectedSpace
---
We first show that $H$ is strongly connected. Let $g : H \to \mathbb{R}$ be continuous. For every $x \in H \setminus \{\iota(0)\}$, either $x = \iota(1)$ (so $g(x) = g(\iota(1))$ trivially) or $x \in A$, in which case $i = \Gamma^{-1}(x) \in J$ gives a continuous map $c_i : T \to H$ with $c_i(a^+) = x$ and $c_i(a^-) = \iota(1)$. Because every continuous real-valued function on the Bernstein–Niemytzki corkscrew [takes the same value at both ends](../bernstein-niemytzki-corkscrew/results/ideal-values.md), we have $g(x) = g(c_i(a^+)) = g(c_i(a^-)) = g(\iota(1))$. Since $a_n = \frac{1}{n+2} \to 0$ in $I$ with $a_n > 0$ for all $n$, continuity of $g \circ \iota$ gives $g(\iota(0)) = \lim_{n \to \infty} g(\iota(a_n)) = g(\iota(1))$. Thus $g$ is constant on $H$.

Now let $f : X \to \mathbb{R}$ be continuous. Define $s : H \to X$ by $s(x) = x$. Then $p \circ s = \mathrm{id}_H$, so $s$ is continuous in the initial topology, and hence $f \circ s : H \to \mathbb{R}$ is constant. Finally, $\iota(0)$ and $\omega$ have the same open neighbourhoods in $X$, so every continuous map from $X$ into the Hausdorff space $\mathbb{R}$ takes the same value at both: $f(\omega) = f(\iota(0))$. Therefore $f$ is constant on $X$, and $X$ is strongly connected. $\blacksquare$

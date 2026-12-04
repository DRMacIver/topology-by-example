---
value: true
status: lean
lean: TopologyByExample.HewittCondensedLongPlank.stronglyConnectedSpace
---
We first show that every continuous map $h : T \to \mathbb{R}$ on the connected long-plank corkscrew satisfies $h(a^-) = h(a^+)$. Let $P_{\mathrm{ord}} = ((\omega_1 + 1) \times (\mathbb{N} + 1)) \setminus \{(\omega_1, \omega)\}$ be the deleted Tychonoff plank and let $T_{\mathrm{ord}}$ be the [Tychonoff corkscrew](../tychonoff-corkscrew/index.md). Define $\phi : P_{\mathrm{ord}} \to P$ by sending $(\alpha, k)$ to $((\alpha, 0), 1 - 1 / (k + 1))$ for $\alpha < \omega_1$ and $k \in \mathbb{N}$, sending $(\omega_1, k)$ to $(\infty, 1 - 1 / (k + 1))$, and sending $(\alpha, \omega)$ to $((\alpha, 0), 1)$. This map is continuous and pulls the top and right edges $H, K$ of $P$ back precisely to the top and right edges of $P_{\mathrm{ord}}$, so it induces a continuous map $\Phi : T_{\mathrm{ord}} \to T$ fixing $a^-$ and $a^+$. Every continuous real-valued function on $T_{\mathrm{ord}}$ [takes the same value at both ends](../tychonoff-corkscrew/results/ideal-values.md), so $h(a^-) = (h \circ \Phi)(a^-) = (h \circ \Phi)(a^+) = h(a^+)$.

Now let $f : X \to \mathbb{R}$ be continuous, and let $x, y \in X$. Set $i = \Gamma^{-1}(x, y)$. Because $c_i : T \to X$ is continuous, the composition $f \circ c_i : T \to \mathbb{R}$ is continuous, and hence
$$f(x) = f(c_i(a^+)) = f(c_i(a^-)) = f(y).$$
Thus $f$ is constant. $\blacksquare$

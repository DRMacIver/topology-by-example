---
value: true
status: lean
lean: TopologyByExample.UltrafilterCorkscrewTreeLarge.stronglyConnectedSpace
---
## Proof

Let $f : X \to \mathbb{R}$ be continuous and let $w \in X$. We show that $f(w)$ is the limit of $f(a_n)$ along $\mathcal{U}$. This limit does not depend on $w$, so $f$ is constant.

The map $g = f \circ c_w : H_{\mathcal{U}} \to \mathbb{R}$ is continuous. Consider level $k$ of $H_{\mathcal{U}}$, a copy of the plank $P_{\mathcal{U}}$. For each $n \in \mathbb{N}_{\mathcal{U}}$ the map $\alpha \mapsto g(\alpha, n)$ is continuous on $\omega_1$, hence constant beyond some countable ordinal. Since $\mathbb{N}_{\mathcal{U}}$ is countable, one countable ordinal $\alpha_k$ serves for all $n$. Let $v_k$ be the value of $g$ on the top edge $H$ beyond $\alpha_k$. For $n \in \mathbb{N}$, continuity at the point $(\omega_1, n)$ of the right edge $K$ shows that $g(\omega_1, n) = g(\alpha, n)$ for $\alpha > \alpha_k$. For a fixed $\alpha > \alpha_k$, continuity at $(\alpha, \infty)$ gives $g(\alpha, n) \to v_k$ along $\mathcal{U}$. Hence $g(\omega_1, n) \to v_k$ along $\mathcal{U}$.

Consecutive levels share either the edge $H$ or the edge $K$. In the first case their values on $H$ agree beyond a countable ordinal, and in the second their values on $K$ have the same limit along $\mathcal{U}$. So $v_k = v_0$ for every $k$. Every neighbourhood of $a^-$ contains all levels from some level on, and each level has points at which $g$ takes the value $v_0$. So $f(w) = g(a^-) = v_0$. The right edge of level $0$ consists of the points $r_n$, so $v_0$ is the limit of $g(r_n) = f(a_n)$ along $\mathcal{U}$. $\blacksquare$

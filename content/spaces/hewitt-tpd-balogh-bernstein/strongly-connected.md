---
value: true
status: lean
lean: instance
---
Let $f : X \to \mathbb{R}$ be continuous and let $x, y \in X$. Since $\Gamma : I \to X \times X$ is a bijection, there is a unique index $i \in I$ with $\Gamma(i) = (x, y)$. The composite $f \circ c_i : T \to \mathbb{R}$ is continuous on the Bernstein TPD corkscrew $T$. [Every continuous real-valued function on $T$ takes the same value at the two ideal ends](../hewitt-bernstein-tpd/strongly-connected.md) $a^-$ and $a^+$. So we obtain $f(x) = (f \circ c_i)(a^+) = (f \circ c_i)(a^-) = f(y)$. Thus $f$ is constant. $\blacksquare$

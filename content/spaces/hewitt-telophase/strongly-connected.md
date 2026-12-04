---
value: true
status: lean
lean: TopologyByExample.HewittTelophase.stronglyConnectedSpace
---
Let $f : X \to \mathbb{R}$ be continuous. We show that $f(x) = f(\iota(z_0))$ for every $x \in X$.

First suppose $x \notin \{\iota(0_0), \iota(0_1)\}$. If $x = \iota(z_0)$, the equality is immediate. Otherwise $x \in A$, so putting $i = \Gamma^{-1}(x) \in J$ gives a continuous map $c_i : T \to X$ with $c_i(a^+) = x$ and $c_i(a^-) = \iota(z_0)$. Because $f \circ c_i : T \to \mathbb{R}$ is continuous and every continuous real-valued function on the Bernstein–Niemytzki corkscrew [takes the same value at both ends](../bernstein-niemytzki-corkscrew/results/ideal-values.md),
$$f(x) = f(c_i(a^+)) = f(c_i(a^-)) = f(\iota(z_0)).$$

Now let $b \in \{0, 1\}$. Every open neighbourhood $U$ of $\iota(0_b)$ in $X$ has $0_b \in \iota^{-1}(U)$, so $\iota^{-1}(U)$ contains $(0, \varepsilon) \cap (0, 1]$ for some $\varepsilon > 0$. Thus $\iota(0_b)$ lies in the closure of $\{\iota(t) : t \in (0, 1]\}$, on which $f$ constantly takes the value $f(\iota(z_0))$. By continuity of $f$ into the Hausdorff space $\mathbb{R}$, $f(\iota(0_b)) = f(\iota(z_0))$. Hence $f$ is constant on $X$, so $X$ is strongly connected. $\blacksquare$

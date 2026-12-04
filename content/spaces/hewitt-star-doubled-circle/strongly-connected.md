---
value: true
status: lean
lean: TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
---
Let $f : X \to \mathbb{R}$ be continuous. We show that $f(x) = f(z_0)$ for every $x \in X$.

If $x = z_0$, the equality is immediate. If $x \ne z_0$, put $i = \Gamma^{-1}(0, x) \in J$. Then $c_i : T \to X$ is continuous by definition of the final topology, with $c_i(a^+) = x$ and $c_i(a^-) = z_0$. Because $f \circ c_i : T \to \mathbb{R}$ is continuous and every continuous real-valued function on the Bernstein–Niemytzki corkscrew [takes the same value at both ends](../bernstein-niemytzki-corkscrew/results/ideal-values.md), we have
$$f(x) = f(c_i(a^+)) = f(c_i(a^-)) = f(z_0).$$
Hence $f(x) = f(y)$ for all $x, y \in X$, so $X$ is strongly connected. $\blacksquare$

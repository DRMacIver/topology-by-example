---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_hasCountableDispersionSet
---
## Proof

Let $S \subseteq X$ be countable. Since $\{0\} \times \mathbb{R}$ is uncountable, $X \setminus S$ contains at least two points. Moreover, $X \setminus S$ is hyperconnected (hence connected): given any two nonempty open sets $U, V$ in $X$ meeting $X \setminus S$ at $x = (m, s)$ and $y = (n, t)$, set $k = \max(m, n) + 1$ and $M = \max(s + c(k - m), t + c(k - n))$. The uncountable set $\{k\} \times (M, M + 1)$ cannot be contained in the countable set $S$, so it contains a point $z = (k, r) \notin S$. Then $x \le z$ and $y \le z$, so $z \in U \cap V \cap (X \setminus S)$. Hence $X \setminus S$ is connected with more than one point, so $X$ has no countable dispersion set. $\blacksquare$

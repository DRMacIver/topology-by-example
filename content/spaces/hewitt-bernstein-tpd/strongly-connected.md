---
value: true
status: lean
lean: TopologyByExample.HewittBernsteinTPD.stronglyConnectedSpace
---
Let $f : X \to \mathbb{R}$ be continuous and let $x, y \in X$. Since $\Gamma : \mathbb{R} \to X \times X$ is a bijection, there is a unique $i \in \mathbb{R}$ with $\Gamma(i) = (x, y)$. The composite $f \circ c_i : T \to \mathbb{R}$ is continuous on the corkscrew $T$.

Because $B$ is dense in the open upper half-plane, any two tangent discs in $L$ intersect in $L$ whenever their Euclidean discs meet in $\mathbb{R} \times (0, \infty)$. By the Baire category argument on the alternating Bernstein subsets $H, K \subseteq \mathbb{R} \times \{0\}$ of $L$, every continuous real-valued function on $T$ takes the same value at the two ends $a^-$ and $a^+$. Hence $f(x) = (f \circ c_i)(a^+) = (f \circ c_i)(a^-) = f(y)$, so $f$ is constant. $\blacksquare$

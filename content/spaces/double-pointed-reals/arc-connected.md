---
value: true
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_real_prod_indiscrete
---
Let $(x, i)$ and $(y, j)$ be two distinct points of $\mathbb{R} \times \{0, 1\}$. We construct
an injective continuous map $\gamma : I \to \mathbb{R} \times \{0, 1\}$ from $(x, i)$ to
$(y, j)$. Every map into the indiscrete space $\{0, 1\}$ is continuous, so $\gamma$ is
continuous as soon as its first coordinate is continuous.

*Case $x \ne y$.* Define $\gamma(t) = ((1 - t)x + ty, s(t))$, where $s(t) = i$ for
$0 \le t < 1$ and $s(1) = j$. The first coordinate is continuous and strictly monotone, hence
injective, so $\gamma$ is an injective continuous path from $(x, i)$ to $(y, j)$.

*Case $x = y$ and $i \ne j$.* Define $\gamma : I \to \mathbb{R} \times \{0, 1\}$ by
$$\gamma(t) = \begin{cases}
(x + 2t, i) & \text{if } 0 \le t \le 1/2, \\
(x + 2(1 - t), j) & \text{if } 1/2 < t \le 1.
\end{cases}$$
The first coordinate $t \mapsto x + 1 - |2t - 1|$ is continuous on $I$, so $\gamma$ is
continuous. On $[0, 1/2]$ the first coordinate is strictly increasing, on $(1/2, 1]$ it is
strictly decreasing, and points in the two pieces have distinct second coordinates $i \ne j$;
hence $\gamma$ is injective, with $\gamma(0) = (x, i)$ and $\gamma(1) = (x, j)$.
$\blacksquare$

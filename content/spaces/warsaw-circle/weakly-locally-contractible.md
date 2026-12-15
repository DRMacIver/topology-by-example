---
value: false
status: lean
lean: TopologyByExample.SatW1Warsaw.warsawCircle_not_weakLocalContractible
---
We show that the origin $p_0 = (0, 0) \in W$ has no contractible neighbourhood. Suppose for a
contradiction that $N \subseteq W$ is a contractible neighbourhood of $p_0$.

*$N$ contains $G$ and the lower closing arc.* Let
$$A_0 = (\{0\} \times [-2, 0]) \cup ([0, 1] \times \{-2\}) \cup (\{1\} \times [-2, \sin 1]).$$
Since $N$ is a neighbourhood of $p_0$, there is $\varepsilon > 0$ such that $W \cap B(p_0, \varepsilon) \subseteq N$.
For any $r > 0$, choose $x_0 \in (0, \min(\varepsilon/2, r, 1))$ with $\sin(1/x_0) = 0$; then
$q_0 = (x_0, 0) \in G$ lies in $N$. Because $N$ is contractible it is path connected, so there is a
path $\gamma : I \to N$ from $p_0$ to $q_0$. As in the proof that $W$ is [acyclic](acyclic.md),
$\gamma$ misses some tail $\{p \in W : 0 < p_1 < \delta,\; p_2 > -3/2\}$ with $\delta \in (0, 1/2)$,
so $\gamma$ takes values in the truncated arc $W_\delta$. The continuous injection
$\varphi : W_\delta \to [-3, 5 + \sin 1 - \delta]$ (defined on $A$ by
$(x, y) \mapsto 2x + (2x - 1)(y + 2)$ and on $G \cap \{x \ge \delta\}$ by
$(x, y) \mapsto 5 + \sin 1 - x$) satisfies $\varphi(p_0) = -2$ and
$\varphi(q_0) = 5 + \sin 1 - x_0$. By the intermediate value theorem applied to
$\varphi \circ \gamma$, the image of $\gamma$ contains every point of $W_\delta$ whose image under
$\varphi$ lies in $[-2, 5 + \sin 1 - x_0]$; in particular, $N$ contains $A_0$ and
$G \cap \{x \ge x_0\}$. Letting $r$ vary over all positive reals shows that $G \subseteq N$ as well.

*Contradiction via lifting a map to the circle.* Define $g : W \to S^1$ by
$g(x, y) = e^{i\pi x}$ on the closed sine curve $\overline{S} = G \cup L$, and by
$g(x, y) = e^{i\theta(x, y)}$ on $A$, where
$$\theta(x, y) = \frac{\pi}{3}\left((1 - x)\min(y + 1, 0) - 2x - \frac{x(y + 2)}{\sin 1 + 2}\right).$$
The two formulas agree on $\overline{S} \cap A = L \cup \{(1, \sin 1)\}$ (both give $1$ on $L$ and
$-1$ at $p_1 = (1, \sin 1)$), so $g$ is continuous. Because $N$ is contractible, the restriction
$g|_N : N \to S^1$ is nullhomotopic; lifting the nullhomotopy along the covering map
$t \mapsto e^{it}$ from $\mathbb{R}$ to $S^1$ yields a continuous map $F : N \to \mathbb{R}$ with
$e^{i F(p)} = g(p)$ for all $p \in N$.

The subset $S_1 = G \cup \{p_0\} \subseteq N$ is connected, and on $S_1$ the continuous function
$p \mapsto F(p) - \pi p_1$ takes values in $2\pi\mathbb{Z}$, so it is constant; evaluating at $p_0$
and $p_1$ gives $F(p_1) - F(p_0) = \pi$. Similarly $A_0 \subseteq N$ is connected, and on $A_0$ the
continuous function $p \mapsto F(p) - \theta(p)$ takes values in $2\pi\mathbb{Z}$, so it is
constant; since $\theta(p_0) = 0$ and $\theta(p_1) = -\pi$, evaluating at $p_0$ and $p_1$ gives
$F(p_1) - F(p_0) = -\pi$. This contradicts $\pi > 0$. $\blacksquare$

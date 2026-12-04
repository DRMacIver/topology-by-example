---
value: true
status: lean
lean: TopologyByExample.SplitOriginHewittBernsteinTPD.stronglyConnectedSpace
---
First, the open subspace $H' = H \setminus \{p_0\}$ is strongly connected. For any continuous function $g : H' \to \mathbb{R}$ and any two points $u, v \in H'$, let $i = \Gamma^{-1}(u, v)$. If $i \ne 0$, the entire corkscrew copy $c_i : T \to H$ avoids $p_0$ (its ordinary points have first coordinate $i \ne 0$, and its ends are $u, v \ne p_0$), so $g \circ c_i : T \to \mathbb{R}$ is continuous and gives $g(u) = g(c_i(a^+)) = g(c_i(a^-)) = g(v)$. If $i = 0$, pick a real number $r \notin \{0, u_1, v_1\}$ (where $u_1, v_1$ are the first coordinates of $u, v$) and set $w = (r, 0, (0, 0)) \in H'$; then $\Gamma^{-1}(u, w) \ne 0$ and $\Gamma^{-1}(w, v) \ne 0$, giving $g(u) = g(w) = g(v)$. Thus every continuous real-valued function on $H'$ is constant.

Second, $H'$ is dense in $Y$: every open neighbourhood of $p^+$ contains $Q^+(\varepsilon)$ for some $\varepsilon > 0$, which is nonempty by density of $B$ in the open rectangle $(x_0, x_0 + \varepsilon) \times (y_0, y_0 + \varepsilon)$; similarly every open neighbourhood of $p^-$ contains $Q^-(\varepsilon) \ne \emptyset$.

Now let $f : Y \to \mathbb{R}$ be continuous. Its restriction to $H'$ is constant, taking some value $c \in \mathbb{R}$. Because $H'$ is dense in $Y$ and $\mathbb{R}$ is Hausdorff, $f$ takes the constant value $c$ on all of $Y$. $\blacksquare$

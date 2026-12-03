---
value: true
status: lean
lean: instance
---
Because $C = \{0\} \cup \{2^{-m} : m \in \mathbb{N}\}$ is closed in $\mathbb{R}$ and each coordinate projection on $H$ is continuous, $E_d$ is closed in the complete space $H$. For every $x \in E_d$, the point $F(x) = (u, t)$ satisfies
$$t = h(x) > 0, \qquad \lVert u \rVert_2 = h(x)^2 \lVert x \rVert_2 = h(x)\bigl(1 - h(x)\bigr) = t - t^2, \qquad x = t^{-2} u.$$
The norm equation $\lVert u \rVert_2 = t - t^2$ also holds at $p = (0, 0)$.

Let $((u_n, t_n))_{n \in \mathbb{N}}$ be a sequence in $X$ converging to $(u, t) \in H \times \mathbb{R}$. By continuity of the norm and coordinates, $t \ge 0$ and $\lVert u \rVert_2 = t - t^2$. If $t = 0$, then $\lVert u \rVert_2 = 0$, so $u = 0$ and $(u, t) = p \in X$. If $t > 0$, then $t_n > 0$ for all sufficiently large $n$, so $(u_n, t_n) = F(x_n)$ with $x_n = t_n^{-2} u_n \in E_d$. Applying the continuous map $(v, s) \mapsto s^{-2} v$ (for $s > 0$) shows that $x_n$ converges in $H$ to $x = t^{-2} u$, which lies in $E_d$ since $E_d$ is closed in $H$. Moreover, $\lVert x \rVert_2 = t^{-2} \lVert u \rVert_2 = t^{-1} - 1$, so $h(x) = t$ and $F(x) = (u, t) \in X$. Thus $X$ is closed in the complete metric space $H \times \mathbb{R}$, and its inherited metric is complete. $\blacksquare$

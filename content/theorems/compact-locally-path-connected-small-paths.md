---
name: Uniformly small paths in compact locally path connected spaces
kind: general
status: lean
lean: TopologyByExample.Peano.exists_uniform_small_path_family
---
## Statement

Let $X$ be a nonempty compact [path connected](../properties/path-connected.md) [locally path connected](../properties/locally-path-connected.md) metric space. One can choose, for each $x, y \in X$, a path $p_{x,y}$ from $x$ to $y$ such that for every $\varepsilon > 0$ there is $\delta > 0$ satisfying
$$d(x, y) < \delta \quad \Longrightarrow \quad d(p_{x,y}(t), x) < \varepsilon \quad (0 \le t \le 1).$$

## Proof

First fix $\varepsilon > 0$. Because $X$ is locally path connected, every point $z \in X$ has a path-connected open neighbourhood $U_z \subseteq B(z, \varepsilon / 2)$. A Lebesgue number for the open cover $\{U_z : z \in X\}$ of the compact metric space $X$ gives $\delta > 0$ such that any two points $x, y \in X$ with $d(x, y) < \delta$ lie in a single set $U_z$. A path from $x$ to $y$ inside $U_z$ stays within $\varepsilon$ of $x$: for every $t \in I$, the triangle inequality gives
$$d(p(t), x) \le d(p(t), z) + d(z, x) < \frac{\varepsilon}{2} + \frac{\varepsilon}{2} = \varepsilon.$$

For each $n \in \mathbb{N}$, let $d_n > 0$ be a radius produced in this way for the bound $1/(n + 1)$. Define a decreasing positive sequence $(s_n)_{n \in \mathbb{N}}$ recursively by $s_0 = \min(d_0, 1)$ and $s_{n+1} = \min(s_n, d_{n+1}, 1/(n + 2))$, so that $s_n \le d_n$ and $s_n \le 1/(n + 1)$ for all $n$.

We now choose $p_{x,y}$ for each pair $x, y \in X$. If $x = y$, take $p_{x,y}$ to be the constant path at $x$. If $x \ne y$, then $d(x, y) > 0$, and because $s_n \to 0$ there is a least index $k \in \mathbb{N}$ with $s_k \le d(x, y)$. If $k = 0$, choose any path from $x$ to $y$ (using path connectedness of $X$). If $k > 0$, then $d(x, y) < s_{k-1} \le d_{k-1}$, so by the choice of $d_{k-1}$ there is a path $p_{x,y}$ from $x$ to $y$ with $d(p_{x,y}(t), x) < 1/k$ for all $t \in I$.

Given $\varepsilon > 0$, pick $n \in \mathbb{N}$ with $1/(n + 1) < \varepsilon$ and put $\delta = s_{n+1} > 0$. Suppose $d(x, y) < \delta$. If $x = y$, then $d(p_{x,y}(t), x) = 0 < \varepsilon$ for all $t \in I$. Otherwise, since $(s_m)$ is decreasing, $s_m \ge s_{n+1} > d(x, y)$ for all $m \le n + 1$, so the least index $k$ with $s_k \le d(x, y)$ satisfies $k \ge n + 2$. Hence $d(p_{x,y}(t), x) < 1/k < 1/(n + 1) < \varepsilon$ for all $t \in I$. $\blacksquare$

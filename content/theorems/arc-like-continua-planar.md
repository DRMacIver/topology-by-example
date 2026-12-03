---
name: Arc-like continua are planar
kind: general
status: lean
lean: TopologyByExample.ArcLike.HasIntervalMaps.exists_plane_embedding
references:
  - {source: nadler-continuum-theory, locator: "12.20, p. 248; 2.34–2.36, pp. 32–33"}
---
## Statement

Every [nondegenerate arc-like continuum](arc-like-fiber-diameter.md) admits a closed topological embedding into $\mathbb{R}^2$.

## Proof

Let $X$ be a nondegenerate arc-like continuum. By the [inverse-limit characterisation](arc-like-inverse-limit-characterization.md), $X$ is homeomorphic to the inverse limit of a sequence of unit intervals $I$ with continuous surjective bonding maps $b_k : I \to I$. Writing $\pi_k : X \to I$ for the $k$-th coordinate map under this identification, the proof of that characterisation shows that for every $\varepsilon > 0$ there is $k$ whose projection $\pi_k$ has fibres with pairwise distances less than $\varepsilon$. Inductively choose indices $k_0 < k_1 < \dots$ so that every fibre of $g_n = \pi_{k_n}$ has pairwise distances less than $1/(n + 1)$, and let $f_n = b_{k_n} \circ \dots \circ b_{k_{n+1} - 1} : I \to I$. Then $f_n \circ g_{n+1} = g_n$ for every $n \in \mathbb{N}$.

We construct recursively ambient homeomorphisms $H_n : \mathbb{R}^2 \to \mathbb{R}^2$ and positive numbers $s_n > 0$, setting $u_n(x) = H_n(g_n(x), 0)$. Start with $H_0 = \mathrm{id}_{\mathbb{R}^2}$. At stage $n$, because $H_n$ is injective, $u_n$ has the same fibres as $g_n$, so $d_X(x, y) \ge 1/(n + 1)$ implies $u_n(x) \ne u_n(y)$. By [uniform small-fibre control](compact-small-fibers-uniform-control.md), there is $s_n > 0$ such that
$$d_X(x, y) \ge \frac{1}{n + 1} \quad \Longrightarrow \quad \|u_n(x) - u_n(y)\|_\infty > 2 s_n.$$
Let $\delta_n = \min_{0 \le i \le n} s_i / (2 \cdot 2^n) > 0$. Applying the [plane-chart interval approximation](plane-chart-interval-approximation.md) to $H_n$ and $f_n$ with tolerance $\delta_n$ produces a homeomorphism $H_{n+1} : \mathbb{R}^2 \to \mathbb{R}^2$ such that $\|H_{n+1}(t, 0) - H_n(f_n(t), 0)\|_\infty \le \delta_n$ for all $t \in I$. Substituting $t = g_{n+1}(x)$ and using $f_n(g_{n+1}(x)) = g_n(x)$ gives
$$\|u_{n+1}(x) - u_n(x)\|_\infty \le \frac{s_i}{2 \cdot 2^n} \qquad \text{for all } i \le n \text{ and } x \in X.$$

Taking $i = 0$ shows that $(u_n)$ is uniformly Cauchy, so it converges uniformly to a continuous map $u : X \to \mathbb{R}^2$. For each $i \in \mathbb{N}$ and $x \in X$, summing the step bounds for $n \ge i$ gives
$$\|u_i(x) - u(x)\|_\infty \le \sum_{n=i}^{\infty} \frac{s_i}{2 \cdot 2^n} = s_i 2^{-i} \le s_i.$$
If $x, y \in X$ are distinct, choose $i \in \mathbb{N}$ with $1/(i + 1) \le d_X(x, y)$. Then $\|u_i(x) - u_i(y)\|_\infty > 2 s_i$, while both $u(x)$ and $u(y)$ lie within $s_i$ of $u_i(x)$ and $u_i(y)$ respectively, so the triangle inequality gives $u(x) \ne u(y)$. Thus $u$ is a continuous injection from the compact space $X$ into the Hausdorff space $\mathbb{R}^2$, and is therefore a closed topological embedding. $\blacksquare$

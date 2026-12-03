---
value: true
status: lean
lean: instance
---
*Connectedness of $X$.* Let $U$ be a clopen subset of $X$ omitting $p$. Since $X \setminus U$ is an open neighbourhood of $p$, some ball $B(p, r)$ with $r > 0$ is disjoint from $U$. For every $x \in E_d$, since $h(x) \lVert x \rVert_2 < 1$, we have
$$d(F(x), p) = \max\bigl(h(x)^2 \lVert x \rVert_2, h(x)\bigr) = h(x) = \frac{1}{1 + \lVert x \rVert_2}.$$
Hence every $x \in F^{-1}(U)$ satisfies $h(x) \ge r$, so $\lVert x \rVert_2 \le r^{-1}$. Because $F$ is continuous, $F^{-1}(U)$ is clopen in $E_d$. By the result that [every nonempty clopen subset of $E_d$ is unbounded](../complete-erdos-space/results/clopen-unbounded.md), $F^{-1}(U)$ must be empty. Since $p \notin U$, it follows that $U = \emptyset$. If a clopen subset $U$ contains $p$, then its complement omits $p$ and is therefore empty. Thus the only clopen subsets of $X$ are $\emptyset$ and $X$, so $X$ is connected (and has at least two points, such as $p$ and $F(0) = (0, 1)$).

*Total disconnectedness of $X \setminus \{p\}$.* Every point $(u, t) \in X \setminus \{p\}$ has $t > 0$, so the map $(u, t) \mapsto t^{-2} u$ is continuous and injective from $X \setminus \{p\}$ into $E_d$. As for [$E_c$](../complete-erdos-space/totally-separated.md), any two distinct points of $E_d$ differ in some coordinate and are separated by an irrational cut in that coordinate, so $E_d$ is totally separated and in particular totally disconnected. The continuous image of any connected subset of $X \setminus \{p\}$ is a connected subset of $E_d$ and therefore has at most one point; by injectivity, the original subset has at most one point. Thus $X \setminus \{p\}$ is totally disconnected, making $p$ a dispersion point of $X$. $\blacksquare$

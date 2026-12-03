---
name: Arc-like continua as inverse limits of arcs
kind: general
status: lean
lean: TopologyByExample.ArcLike.hasIntervalMaps_iff_onto_inverse_limit
references:
  - {source: nadler-continuum-theory, locator: "12.17–12.19, pp. 241–247"}
---
## Statement

Let $X$ be a compact metric space. The following conditions are equivalent.

1. For every $\varepsilon > 0$, there is a continuous surjection $g : X \to I$ such that $g(x) = g(y)$ implies $d_X(x, y) < \varepsilon$.
2. There exist continuous surjections $f_n : I \to I$ ($n \in \mathbb{N}$) such that $X$ is homeomorphic to the inverse limit of $(I, f_n)$.

By the [fibre-diameter equivalence](arc-like-fiber-diameter.md), the first condition is equivalent to the strict fibre-diameter condition for a nondegenerate arc-like continuum.

## Proof

*An inverse-limit representation gives fine interval maps.* Identify $X$ with the inverse limit $L$ of $(I, f_n)$ and fix $\varepsilon > 0$. Suppose for contradiction that for every $n \in \mathbb{N}$ the projection $\pi_n : X \to I$ has a fibre containing points at distance at least $\varepsilon$. Then the sets
$$F_n = \{(x, y) \in X^2 : d_X(x, y) \ge \varepsilon,\ \pi_n(x) = \pi_n(y)\}$$
are nonempty and closed in the compact space $X^2$, hence compact. Because $f_n \circ \pi_{n+1} = \pi_n$, we have $F_{n+1} \subseteq F_n$ for all $n$. By compactness, $\bigcap_{n \in \mathbb{N}} F_n$ is nonempty; pick $(x, y)$ in this intersection. Then $\pi_n(x) = \pi_n(y)$ for every $n$, so $x = y$, contradicting $d_X(x, y) \ge \varepsilon$. Hence some projection $\pi_n$ has fibres with pairwise distances less than $\varepsilon$, and $\pi_n$ is [surjective](sequential-inverse-limit-projections.md) because every bonding map $f_k$ is surjective.

*Fine interval maps give an inverse-limit representation.* Choose a continuous surjection $g_0 : X \to I$ whose fibres have pairwise distances less than $1$. By [uniform small-fibre control](compact-small-fibers-uniform-control.md), there is $r_0 \in (0, 1/8]$ such that $d_X(x, y) \ge 1$ implies $|g_0(x) - g_0(y)| > 2 r_0$.

Suppose that continuous surjections $g_0, \dots, g_n : X \to I$, continuous maps $f_0, \dots, f_{n-1} : I \to I$, and radii $r_0, \dots, r_n \in (0, 1/8]$ have been chosen so that each $g_k$ has fibres of pairwise distance less than $1/(k + 1)$ and satisfies $|g_k(x) - g_k(y)| > 2 r_k$ whenever $d_X(x, y) \ge 1/(k + 1)$. For each $i \le n$, the composition $h_{i,n} = f_i \circ \dots \circ f_{n-1} : I \to I$ (with $h_{n,n} = \mathrm{id}_I$) is uniformly continuous on the compact space $I$. Hence there is $\eta_n > 0$ such that $|s - t| < \eta_n$ implies $|h_{i,n}(s) - h_{i,n}(t)| \le r_i / (2 \cdot 2^n)$ for all $i \le n$.

By the [approximate factorisation theorem](approximate-interval-factorization.md) applied to $g_n$ and $\eta_n$, there is $\varepsilon_n > 0$ such that every continuous surjection $h : X \to I$ with fibres of pairwise distance less than $\varepsilon_n$ admits a continuous map $f : I \to I$ with $|g_n(x) - f(h(x))| < \eta_n$ for all $x \in X$. Choose a continuous surjection $g_{n+1} : X \to I$ whose fibres have pairwise distances less than $\min(\varepsilon_n, 1/(n + 2))$, let $f_n : I \to I$ be the resulting map satisfying $|g_n(x) - f_n(g_{n+1}(x))| < \eta_n$, and by [uniform small-fibre control](compact-small-fibers-uniform-control.md) choose $r_{n+1} \in (0, 1/8]$ such that $d_X(x, y) \ge 1/(n + 2)$ implies $|g_{n+1}(x) - g_{n+1}(y)| > 2 r_{n+1}$. Then for all $i \le n$ and $x \in X$, writing $A_{i,k} = h_{i,k} \circ g_k$, we have
$$|A_{i,n}(x) - A_{i,n+1}(x)| = |h_{i,n}(g_n(x)) - h_{i,n}(f_n(g_{n+1}(x)))| \le \frac{r_i}{2 \cdot 2^n}.$$

For any distinct $x, y \in X$, choosing $i \in \mathbb{N}$ with $1/(i + 1) \le d_X(x, y)$ gives $|g_i(x) - g_i(y)| > 2 r_i$. Thus the [controlled approximate-sequence theorem](approximate-inverse-limit-homeomorphism.md) yields a homeomorphism $\varphi : X \to L$ onto the inverse limit $L$ of $(I, f_n)$, whose $i$-th coordinate $\varphi_i : X \to I$ satisfies $|\varphi_i(x) - g_i(x)| \le r_i \le 1/8$ for all $x \in X$.

Because $L$ is [nonempty and connected](sequential-inverse-limit-connected.md) and $X \cong L$, each image $J_i = \varphi_i(X) \subseteq I$ is compact and connected. Since $g_i$ is surjective, choosing points in $g_i^{-1}(0)$ and $g_i^{-1}(1)$ gives values of $\varphi_i$ in $[0, 1/8]$ and $[7/8, 1]$, so $J_i$ contains at least two points and is therefore a nondegenerate closed interval. Because $\varphi : X \to L$ is surjective, every point $z \in L$ has $z_i \in J_i$ for all $i$; consequently $f_i(J_{i+1}) = J_i$, and the inverse limit of $(J_i, f_i|_{J_{i+1}})$ has the same underlying set and subspace topology as $L$. Conjugating each restriction $f_i|_{J_{i+1}} : J_{i+1} \to J_i$ by affine homeomorphisms $J_i \cong I$ yields continuous surjections $\tilde{f}_n : I \to I$ whose inverse limit is homeomorphic to $L$ and hence to $X$. $\blacksquare$

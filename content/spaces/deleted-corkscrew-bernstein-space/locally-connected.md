---
value: true
status: lean
lean: instance
---
## Proof

Let $z \in B(X)$ and let $W \subseteq B(X)$ be an open neighbourhood of $z$. We construct a
connected open neighbourhood $C$ of $z$ with $C \subseteq W$.

*Case 1: $z = e(x, y; s)$ is an edge point.* By condition (2), the preimage of $W$ along the edge
$(x, y)$ is an open subset of $A^\circ$ containing $s$. Because $A^\circ = A \setminus \{p_0, p_1\}$
is open in $A$, there exists $\delta > 0$ such that the open metric ball $B_A(s, \delta)$ in $A$
lies in $A^\circ$ and maps into $W$ under $t \mapsto e(x, y; t)$. The open ball $B_A(s, \delta)$ is
the intersection of $A$ with an open convex subset of $\mathbb{R}^2$ (an open square), so it is
[connected in $A$](../bernstein-connected-set/results/convex-neighbourhoods.md). Since
$t \mapsto e(x, y; t)$ is an open embedding, $C = \{e(x, y; t) : t \in B_A(s, \delta)\}$ is a
connected open neighbourhood of $z$ contained in $W$.

*Case 2: $z = v(x)$ is a vertex.* By condition (4), choose an open neighbourhood $U \subseteq X$ of
$x$ with $U \subseteq v^{-1}(W)$ such that $e(u, w; s) \in W$ for all distinct $u, w \in U$ and
all $s \in A^\circ$. By condition (3), for each $u \in U$ and $w \in X \setminus \{u\}$ choose
$\varepsilon(u, w) \in (0, d_0 / 2]$ such that $e(u, w; s) \in W$ whenever
$d(s, p_0) < \varepsilon(u, w)$ and $e(w, u; s) \in W$ whenever $d(s, p_1) < \varepsilon(u, w)$.
Define $C \subseteq B(X)$ to consist of all vertices $v(u)$ ($u \in U$) and all edge points
$e(u, w; s)$ such that either $u, w \in U$, or $u \in U$ and $d(s, p_0) < \varepsilon(u, w)$, or
$w \in U$ and $d(s, p_1) < \varepsilon(w, u)$.

By construction $v(x) \in C \subseteq W$, and $C$ satisfies conditions (1)–(4), so $C$ is open in
$B(X)$. To see that $C$ is connected, we show that every point of $C$ lies in a connected subset of
$C$ containing $v(x)$, using the continuous edge maps $\varphi_{u,w} : A \to B(X)$ from
[the proof of connectedness](connected.md). For each $u \in U$, let $T_u = \{v(x)\}$ if $u = x$ and
$T_u = \varphi_{x, u}(A)$ if $u \ne x$; then $T_u \subseteq C$ is connected and contains $v(x)$ and
$v(u)$. Now let $e(u, w; s) \in C$.

- If $u, w \in U$, then $\varphi_{u, w}(A) \subseteq C$ is connected and meets $T_u$ at $v(u)$, so
  $T_u \cup \varphi_{u, w}(A) \subseteq C$ is connected and contains $v(x)$ and $e(u, w; s)$.
- If $u \in U$ and $d(s, p_0) < \varepsilon(u, w)$, then the open ball $B_A(p_0, \varepsilon(u, w))$
  in $A$ is [connected](../bernstein-connected-set/results/convex-neighbourhoods.md) and avoids
  $p_1$ (since $\varepsilon(u, w) \le d_0 / 2 < d_0$). Its image
  $D = \varphi_{u, w}(B_A(p_0, \varepsilon(u, w)))$ is therefore a connected subset of $C$
  containing $v(u) = \varphi_{u, w}(p_0)$ and $e(u, w; s)$, so $T_u \cup D \subseteq C$ is
  connected and contains $v(x)$ and $e(u, w; s)$.
- If $w \in U$ and $d(s, p_1) < \varepsilon(w, u)$, the same argument with
  $B_A(p_1, \varepsilon(w, u))$ and $T_w$ yields a connected subset of $C$ containing $v(x)$ and
  $e(u, w; s)$.

Thus $C$ is a union of connected subsets all containing $v(x)$, so $C$ is connected. $\blacksquare$

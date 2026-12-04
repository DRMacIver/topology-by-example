---
value: true
status: lean
lean: instance
---
## Proof

For any closed set $K \subseteq X$ and real number $r \in (0, d_0 / 2]$, define the *closed collar
lift* $\overline{L}(K, r) \subseteq B(X)$ to consist of all vertices $v(x)$ ($x \in K$) and all
edge points $e(u, w; s)$ such that either $u, w \in K$, or $u \in K$ and $d(s, p_0) \le r$, or
$w \in K$ and $d(s, p_1) \le r$. Its complement satisfies conditions (1)–(4): its vertex trace is
$X \setminus K$, its edge traces are open in $A^\circ$, every vertex $v(x)$ with $x \notin K$ has
collar radius $d_0 / 2$ (by the triangle inequality $d(s, p_0) + d(s, p_1) \ge d_0$), and all
internal edges of $X \setminus K$ avoid $\overline{L}(K, r)$. Thus $\overline{L}(K, r)$ is closed
in $B(X)$, and for every open set $U \subseteq X$ we have
$\overline{L(U, r)} \subseteq \overline{L}(\overline{U}, r)$. Likewise, for any edge
$(u, w) \in E(X)$ and closed set $C \subseteq A^\circ$ staying at distance at least $a > 0$ from
both $p_0$ and $p_1$, the image $e(u, w; C)$ is closed in $B(X)$: its complement has vertex trace
$X$, open edge traces, collar radius $a$ at every vertex, and at each vertex $x$ an open
neighbourhood avoiding at least one of $u, w$ (since $X$ is T₁).

Let $a$ and $b$ be distinct points of $B(X)$. We find open neighbourhoods with disjoint closures in
three cases.

*Case 1: $a = v(x)$ and $b = v(y)$ with $x \ne y$.* Because
[Scott’s modified Arens square is Urysohn](../scott-arens-square/urysohn.md), there exist open
neighbourhoods $U \ni x$ and $V \ni y$ in $X$ with $\overline{U} \cap \overline{V} = \emptyset$.
Set $r = d_0 / 4$. Then $\overline{L(U, r)} \subseteq \overline{L}(\overline{U}, r)$ and
$\overline{L(V, r)} \subseteq \overline{L}(\overline{V}, r)$ are disjoint: $\overline{U}$ and
$\overline{V}$ are disjoint, and $d(s, p_0) \le d_0 / 4$ together with $d(s, p_1) \le d_0 / 4$
contradicts the triangle inequality $d(s, p_0) + d(s, p_1) \ge d_0$.

*Case 2: $a = v(x)$ and $b = e(u, w; s)$.* Using the Urysohn property of $X$ on any endpoint among
$u, w$ distinct from $x$, choose an open neighbourhood $U \subseteq X$ of $x$ such that
$u \in \overline{U}$ implies $u = x$ and $w \in \overline{U}$ implies $w = x$. Because $u \ne w$,
we cannot have both $u \in \overline{U}$ and $w \in \overline{U}$. Put
$r = \min(d(s, p_0), d(s, p_1), d_0) / 4 > 0$, and let
$P = \{t \in A^\circ : d(t, p_0) > 2r,\ d(t, p_1) > 2r\}$ and
$C = \{t \in A^\circ : d(t, p_0) \ge 2r,\ d(t, p_1) \ge 2r\}$. Then $L(U, r)$ and $e(u, w; P)$ are
open neighbourhoods of $v(x)$ and $e(u, w; s)$ whose closures lie in
$\overline{L}(\overline{U}, r)$ and $e(u, w; C)$ respectively, which are disjoint. Exchanging the
roles of $a$ and $b$ handles the symmetric case.

*Case 3: $a = e(u_1, w_1; s_1)$ and $b = e(u_2, w_2; s_2)$.* Set
$r_i = \min(d(s_i, p_0), d(s_i, p_1)) / 2 > 0$ for $i = 1, 2$. If $(u_1, w_1) \ne (u_2, w_2)$, the
open balls $B_{A^\circ}(s_i, r_i)$ embed as open neighbourhoods of $a$ and $b$ whose closures lie
in the disjoint closed sets $e(u_i, w_i; \overline{B}_{A^\circ}(s_i, r_i))$. If
$(u_1, w_1) = (u_2, w_2)$, then $s_1 \ne s_2$; taking $r = \min(r_1, r_2, d(s_1, s_2) / 3) > 0$,
the open balls $B_{A^\circ}(s_1, r)$ and $B_{A^\circ}(s_2, r)$ embed as open neighbourhoods whose
closures lie in the disjoint closed sets $e(u_1, w_1; \overline{B}_{A^\circ}(s_1, r))$ and
$e(u_1, w_1; \overline{B}_{A^\circ}(s_2, r))$. $\blacksquare$

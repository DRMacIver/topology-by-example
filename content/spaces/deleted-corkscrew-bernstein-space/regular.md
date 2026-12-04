---
value: true
status: lean
lean: TopologyByExample.DeletedCorkscrewBernsteinSpace.regularSpace
---
## Proof

Let $z \in B(X)$ and let $W \subseteq B(X)$ be an open neighbourhood of $z$. We find a closed
neighbourhood $C$ of $z$ with $C \subseteq W$, establishing regularity via the equivalent
closed-neighbourhood characterisation of [regularity](../../properties/regular.md).

*Case 1: $z = v(x)$ is a vertex.* By condition (4), choose an open neighbourhood $U_0 \subseteq X$
of $x$ with $U_0 \subseteq v^{-1}(W)$ such that $e(u, w; s) \in W$ for all distinct $u, w \in U_0$
and all $s \in A^\circ$. Because the
[deleted Tychonoff corkscrew is regular](../deleted-tychonoff-corkscrew/regular.md), there exist an
open neighbourhood $U \subseteq X$ of $x$ and a closed set $K \subseteq X$ with
$U \subseteq K \subseteq U_0$. Since $v(u) \in W$ for every $u \in K$, condition (3) yields for
each $u \in K$ and $w \in X \setminus \{u\}$ a radius $\varepsilon(u, w) \in (0, d_0 / 4]$ such
that $e(u, w; s) \in W$ whenever $d(s, p_0) \le \varepsilon(u, w)$ and $e(w, u; s) \in W$ whenever
$d(s, p_1) \le \varepsilon(u, w)$. Define $V \subseteq B(X)$ to consist of all vertices $v(u)$
($u \in U$) and all edge points $e(u, w; s)$ with $u, w \in U$, or $u \in U$ and
$d(s, p_0) < \varepsilon(u, w)$, or $w \in U$ and $d(s, p_1) < \varepsilon(w, u)$; define
$C \subseteq B(X)$ to consist of all vertices $v(u)$ ($u \in K$) and all edge points $e(u, w; s)$
with $u, w \in K$, or $u \in K$ and $d(s, p_0) \le \varepsilon(u, w)$, or $w \in K$ and
$d(s, p_1) \le \varepsilon(w, u)$.

Then $V$ is open in $B(X)$ with $v(x) \in V \subseteq C \subseteq W$. Moreover, $C$ is closed in
$B(X)$: $B(X) \setminus C$ has open vertex trace $X \setminus K$, open edge traces in $A^\circ$,
collar radius $d_0 / 2$ at every vertex $v(y)$ with $y \notin K$ (since $\varepsilon \le d_0 / 4$
and $d(s, p_0) + d(s, p_1) \ge d_0$), and all internal edges of $X \setminus K$ avoid $C$. Thus
$C$ is a closed neighbourhood of $v(x)$ contained in $W$.

*Case 2: $z = e(u, w; s)$ is an edge point.* By condition (2), choose $\delta > 0$ such that
$B_{A^\circ}(s, \delta)$ maps into $W$ under $t \mapsto e(u, w; t)$. Set
$r_0 = \min(d(s, p_0), d(s, p_1)) / 2 > 0$ and $r = \min(\delta / 2, r_0) > 0$. By the triangle
inequality, every $t \in \overline{B}_{A^\circ}(s, r)$ satisfies $d(t, p_0) \ge r_0$ and
$d(t, p_1) \ge r_0$, and maps into $W$. Put $C = e(u, w; \overline{B}_{A^\circ}(s, r))$. Then
$C \subseteq W$ contains the open neighbourhood $e(u, w; B_{A^\circ}(s, r))$ of $z$. Its
complement $B(X) \setminus C$ is open in $B(X)$: it contains all vertices, has open traces on every
edge, satisfies condition (3) with collar radius $r_0$ at every vertex, and satisfies condition (4)
because $X$ is T₁ (being
[totally separated](../deleted-tychonoff-corkscrew/totally-separated.md)). Thus $C$ is a closed
neighbourhood of $z$ contained in $W$. $\blacksquare$

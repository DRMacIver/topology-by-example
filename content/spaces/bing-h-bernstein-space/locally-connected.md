---
value: true
status: lean
lean: TopologyByExample.BingHBernsteinSpace.locallyConnectedSpace
---
## Proof

Let $p \in B(X)$ and let $W \subseteq B(X)$ be an open neighbourhood of $p$. We construct a
connected open neighbourhood $C$ of $p$ with $C \subseteq W$.

*Case 1: $p = e(x, y; s)$ is an edge point.* By condition (2), the preimage of $W$ on the open
edge $(x, y)$ contains a metric ball $B_A(s, r) \subseteq A^\circ$ with $r > 0$. Because every
metric ball in [Bernstein’s connected set](../bernstein-connected-set/index.md) is connected (every
separating continuum in $\mathbb{R}^2$ meets $A$) and the open edge embeds openly,
$C = \{e(x, y; s') : s' \in B_A(s, r)\}$ is a connected open neighbourhood of $p$ in $W$.

*Case 2: $p = v(x)$ is a vertex.* By condition (4), choose an open neighbourhood $U \subseteq X$ of
$x$ with $U \subseteq v^{-1}(W)$ such that $e(u, w; s) \in W$ for all distinct $u, w \in U$ and
all $s \in A^\circ$. By condition (3), for each $u \in U$ and $w \in X \setminus \{u\}$ choose
$\varepsilon(u, w) > 0$ so that $e(u, w; s) \in W$ whenever $d(s, p_0) < \varepsilon(u, w)$ and
$e(w, u; s) \in W$ whenever $d(s, p_1) < \varepsilon(u, w)$. Set
$C = H(U, \text{const}\, U, \varepsilon)$. Then $v(x) \in C \subseteq W$ and $C$ is open in $B(X)$.
Every vertex $v(u)$ ($u \in U$) lies in the connected set $\iota_{x, u}(A) \subseteq C$, and every
edge point $e(u, w; s) \in C$ lies either in $\iota_{u, w}(A) \subseteq C$ (when $u, w \in U$), in
$\iota_{u, w}(B_A(p_0, \varepsilon(u, w))) \subseteq C$ (when $u \in U$ and
$d(s, p_0) < \varepsilon(u, w)$), or in $\iota_{u, w}(B_A(p_1, \varepsilon(w, u))) \subseteq C$
(when $w \in U$ and $d(s, p_1) < \varepsilon(w, u)$). Each of these sets is connected and meets
$\{v(u) : u \in U\}$, so $C$ is connected. $\blacksquare$

---
value: true
status: lean
lean: TopologyByExample.BingHArcSpace.locallyPathConnectedSpace
---
## Proof

Let $p \in A(X)$ and let $W \subseteq A(X)$ be an open neighbourhood of $p$. We construct a
path-connected open neighbourhood $C$ of $p$ with $C \subseteq W$.

*Case 1: $p = e(x, y; t)$ is an edge point.* By condition (2), the preimage of $W$ along the edge
$(x, y)$ is an open subset of $(0, 1)$ containing $t$, so it contains an open interval
$(t - \delta, t + \delta) \subseteq (0, 1)$ with $\delta > 0$. Because the open edge embeds openly
and $(t - \delta, t + \delta)$ is path connected,
$C = \{e(x, y; s) : s \in (t - \delta, t + \delta)\}$ is a path-connected open neighbourhood of $p$
contained in $W$.

*Case 2: $p = v(x)$ is a vertex.* By condition (4), choose an open neighbourhood $U \subseteq X$ of
$x$ with $U \subseteq v^{-1}(W)$ such that $e(u, w; t) \in W$ for all distinct $u, w \in U$ and
all $t \in (0, 1)$. By condition (3), for each $u \in U$ and $w \in X \setminus \{u\}$ choose
$\varepsilon(u, w) > 0$ such that $e(u, w; t) \in W$ for all $t < \varepsilon(u, w)$ and
$e(w, u; t) \in W$ for all $1 - \varepsilon(u, w) < t$. Set $C = H(U, \text{const}\, U, \varepsilon)$.

By construction $v(x) \in C \subseteq W$, and $C$ is open in $A(X)$. Every point of $C$ can be
joined to $v(x)$ by a path inside $C$: for $u \in U \setminus \{x\}$, the edge path $\gamma_{x, u}$
from [the proof of connectedness](connected.md) lies in $C$ because $x, u \in U$; for
$e(u, w; t) \in C$ with $u \in U$ and either $w \in U$ or $t < \varepsilon(u, w)$, the initial
segment $r \mapsto \gamma_{u, w}(rt)$ ($r \in I$) joins $v(u)$ to $e(u, w; t)$ inside $C$; and for
$e(u, w; t) \in C$ with $w \in U$ and $1 - \varepsilon(w, u) < t$, the final segment
$r \mapsto \gamma_{u, w}(1 - r(1 - t))$ joins $v(w)$ to $e(u, w; t)$ inside $C$. Concatenating with
the path from $v(x)$ to $v(u)$ or $v(w)$ shows that $C$ is path connected. $\blacksquare$

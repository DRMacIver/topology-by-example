---
value: false
status: lean
lean: TopologyByExample.ForkedRealLine.not_arcConnectedSpace
---
Suppose for a contradiction that there exists a continuous injection $\gamma : [0, 1] \to X$ with $\gamma(0) = s_0(0)$ and $\gamma(1) = s_1(0)$, and set $f = c \circ \gamma : [0, 1] \to \mathbb{R}$.

*Claim: $f(t) < 0$ for some $t \in [0, 1]$.* Otherwise $f \ge 0$ everywhere. Since $s_0(\mathbb{R}) \cap s_1(\mathbb{R}) = c^{-1}((-\infty, 0))$, the open sheets $s_0(\mathbb{R})$ and $s_1(\mathbb{R})$ would then have disjoint open preimages under $\gamma$ covering $[0, 1]$, both nonempty (containing $0$ and $1$, respectively), contradicting connectedness of $[0, 1]$.

Fix $t \in [0, 1]$ with $f(t) < 0$ and pick $m$ with $f(t) < m < 0$. By the intermediate value theorem applied to $f$ on $[0, t]$ and $[t, 1]$ (since $f(0) = f(1) = 0$), there exist $u_1 \in [0, t]$ and $u_2 \in [t, 1]$ with $f(u_1) = f(u_2) = m$. Because $m < 0$, the two sheets coincide at $m$, so $\gamma(u_1) = \gamma(u_2)$. Injectivity gives $u_1 = u_2$, forcing $u_1 = t$ and $f(t) = m$, a contradiction. $\blacksquare$

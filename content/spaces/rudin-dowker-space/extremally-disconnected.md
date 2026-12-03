---
value: false
status: lean
lean: TopologyByExample.RudinDowker.not_extremallyDisconnected
---
Let $U = \{x \in X : x(2) < x(3)\}$ and $V = \{x \in X : x(3) < x(2)\}$. These sets are disjoint and open: if $x \in U$, define $a$ by $a(3) = x(2)$ and $a(n) = 0$ for $n \ne 3$; then $x \in (a, x] \subseteq U$ because any $y \in (a, x]$ satisfies $y(2) \le x(2) = a(3) < y(3)$. Exchanging the roles of coordinates $2$ and $3$ shows that $V$ is open.

Let $p \in X$ be the point with $p(2) = p(3) = \omega_2$ and $p(n) = \omega_1$ for all $n \notin \{2, 3\}$. Given any basic neighbourhood $(c, p]$ of $p$, put $\gamma = \max(c(2), c(3)) < \omega_2$, and set $a = \gamma + \omega_1$ and $b = \gamma + \omega_1 \cdot 2$. Then $\gamma < a < b < \omega_2$, and both $a$ and $b$ have cofinality $\aleph_1$. Changing coordinates $2$ and $3$ of $p$ to $(a, b)$ gives a point in $(c, p] \cap U$, while changing them to $(b, a)$ gives a point in $(c, p] \cap V$. Hence $p \in \overline{U} \cap \overline{V}$. In an [extremally disconnected](../../properties/extremally-disconnected.md) space, disjoint open sets have disjoint closures, so $X$ is not extremally disconnected. $\blacksquare$

---
value: true
status: lean
lean: TopologyByExample.LexicographicIntegerOmegaOne.instZeroDimensionalSpace
---
## Proof

We show that the cylinders $C_\alpha(x)$ are clopen and form a neighbourhood base at every point $x \in \mathbb{Z}^{\omega_1}$.

*Each cylinder $C_\alpha(x)$ is clopen.* Given $y \in C_\alpha(x)$, let $y^-$ and $y^+$ agree with $y$ at every coordinate except $\alpha$, where $y^-(\alpha) = y(\alpha) - 1$ and $y^+(\alpha) = y(\alpha) + 1$. Then $y^- < y < y^+$. Any $z \in (y^-, y^+)$ must agree with $y$ at every coordinate $\beta < \alpha$: otherwise, at the least coordinate $\beta < \alpha$ where $z(\beta) \ne y(\beta)$, either $z(\beta) < y(\beta) = y^-(\beta)$ gives $z < y^-$ or $z(\beta) > y(\beta) = y^+(\beta)$ gives $z > y^+$. Hence $y \in (y^-, y^+) \subseteq C_\alpha(x)$, so $C_\alpha(x)$ is open. If $y \notin C_\alpha(x)$, then $y$ and $x$ differ at some coordinate $\beta < \alpha$, so $C_\alpha(y)$ is an open neighbourhood of $y$ disjoint from $C_\alpha(x)$. Thus $C_\alpha(x)$ is also closed.

*The cylinders form a neighbourhood base at $x$.* The lexicographic order has no least or greatest element (changing coordinate $0$ down or up by $1$ gives a strictly smaller or larger point), so the open intervals $(l, u)$ with $l < x < u$ form a neighbourhood base at $x$. Given $l < x < u$, let $\beta_1$ be the least coordinate where $l$ and $x$ differ, let $\beta_2$ be the least coordinate where $x$ and $u$ differ, and set $\alpha = \max(\beta_1, \beta_2) + 1 < \omega_1$. Every $y \in C_\alpha(x)$ agrees with $x$ at all coordinates up to $\max(\beta_1, \beta_2)$, so $l < y < u$, giving $C_\alpha(x) \subseteq (l, u)$. $\blacksquare$

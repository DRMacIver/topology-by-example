---
value: true
status: lean
lean: instance
---
## Proof

We show that every basic neighbourhood $U_\varepsilon(x)$ ($\varepsilon > 0$) and every off-axis singleton is clopen; together they form a clopen base.

Off-axis singletons are open by definition and closed because the space is [T₁](t1.md). Each $U_\varepsilon(x)$ is open, and we check that its complement is open. Every off-axis point outside $U_\varepsilon(x)$ is isolated. For any $y \ne x$, the set $U_\varepsilon(x)$ lies in the union of three lines of distinct slopes — vertical, slope $1$, and slope $-1$ — and $U_1(y)$ lies in three parallel translates of those lines. For $y \ne x$, parallel lines of the same slope are disjoint, while each of the six non-parallel pairs meets in at most one point; hence $U_\varepsilon(x) \cap U_1(y)$ is finite. Removing this finite set from $U_1(y)$ leaves an open neighbourhood of $(y, 0)$ (since finite sets are closed in a [T₁](t1.md) space and $(y, 0) \notin U_\varepsilon(x)$) that is disjoint from $U_\varepsilon(x)$. Thus $U_\varepsilon(x)$ is closed as well as open. $\blacksquare$

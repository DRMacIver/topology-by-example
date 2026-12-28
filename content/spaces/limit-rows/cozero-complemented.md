---
value: false
status: lean
lean: TopologyByExample.LimitRows.not_cozeroComplemented
---
Let $U=\bigcup_{n<\omega}D_n$. This is a cozero set. For example,
give points of $D_n$ value $1/(n+1)$ and give $p$ and all points
of $D_\omega$ value zero. The function is continuous at $p$ since
a neighbourhood can omit finitely many initial rows.

Every neighbourhood of $p$ meets $U$, so a disjoint cozero set
$V$ must miss $p$. Its complement is a $G_\delta$ containing $p$,
so it [meets the final row](gdelta-points.md). Thus $U\cup V$
misses an isolated point and cannot be dense. $\blacksquare$

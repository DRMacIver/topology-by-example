---
value: false
status: lean
lean: TopologyByExample.FortRows.not_cozero
---
Put $U=\bigcup_{n>0}R_n$. It is the cozero set of the function
equal to $1/n$ on $R_n$ for $n>0$ and zero elsewhere. This function
is continuous at $p$ since every sufficiently high row has uniformly
small values.

Let $V$ be a cozero set disjoint from $U$. Since $p\in\overline U$
and $V$ is open, $p\notin V$. Write $V=\{x:g(x)\ne 0\}$ for
a continuous real-valued function $g$. For each positive integer $k$,
the closed set $\{x:|g(x)|\ge 1/k\}$ misses $p$, so meets $R_0$
in only countably many points. Their union $V$ therefore misses some
point of $R_0$. That isolated point witnesses that $U\cup V$ is not
dense. $\blacksquare$

---
value: false
status: lean
lean: TopologyByExample.OpenLongRay.not_countablyCompactSpace
---
The open rays $U_n = \{x \in M : x > r_n\}$, $n \in \mathbb{N}$, cover $M$. Indeed let
$p = (\alpha, t) \in M$. If $\alpha > 0$ then $p > r_0$. If $\alpha = 0$ then $t > 0$, so
$2^{-(n+1)} < t$ for some $n$, and $p > r_n$. As $r_0 > r_1 > \cdots$, the union of finitely many
$U_n$ is the one with the largest index $N$ involved, and it misses $r_N$. So this countable open
cover has no finite subcover. $\blacksquare$

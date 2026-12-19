---
value: false
status: lean
lean: TopologyByExample.LiphamGlued.SorgenfreyPlanar.not_paracompactSpace
---
## Proof

The sets $U_n = [n, n+1) \cup (M \setminus \{p\})$, where $[n, n+1) \subseteq F$ and
$n \in \mathbb{Z}$, form an open cover of $X$. Suppose that $\mathcal{R}$ is a locally finite open
refinement. A member of $\mathcal{R}$ lies in a single $U_n$, so infinitely many members meet $F$. Each
of these contains a set $V \setminus \{p\}$, with $V$ a neighbourhood of $p$. Since $p$ is not isolated
in $M$, every neighbourhood of a point $f \in F$ therefore meets all of them, contradicting local
finiteness at $f$. $\blacksquare$

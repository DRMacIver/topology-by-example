---
property: monotonically-normal
value: true
when: [monotonically-normal]
status: lean
lean: TopologyByExample.MichaelModification.monotonicallyNormal
---
Use an [operator for monotone normality](../../../properties/monotonically-normal.md)
$\mu$ on $X$. Singletons in the modification are closed, since they are
inverse images of closed singletons under the inclusion.

For $U$ open in $M(D,L)$ let $W(U)$ be the union of all open sets
in $X$ with trace on $D\cup L$ contained in $U$. Then
$U\cap D\subseteq W(U)$. At $x\in U\cap D$ assign the open neighbourhood
$U\cap\mu(x,W(U))$. At $x\in U\setminus D$ assign $\{x\}$.

If two assigned sets meet and one is a singleton, its point lies in
the other original neighbourhood. Otherwise the points are in $D$ and
the corresponding ambient sets meet. One point then lies in the
other's set $W$, hence in the other original neighbourhood. $\blacksquare$

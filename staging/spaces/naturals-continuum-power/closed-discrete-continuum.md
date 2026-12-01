---
value: true
status: lean
lean: TopologyByExample.NaturalsContinuumPower.closedDiscreteContinuum
---
For $a\in I$, define $d_a\in\mathbb N^I$ by $d_a(a)=0$ and
$d_a(t)=\lceil 1/|a-t|\rceil+1$ for $t\ne a$. The coordinate condition $f(a)=0$ isolates $d_a$ among these functions, and the map $a\mapsto d_a$ is injective.

To prove its image closed, let $p$ belong to its closure. If $p(a)=0$, every neighbourhood fixing the coordinates $a,t$ must contain $d_a$, so $p(t)=d_a(t)$ for all $t$. Otherwise every $p(t)>0$. The balls of radius $1/(p(t)+1)$ about $t$ cover $I$; choose a finite subcover with centres $F$. The neighbourhood of $p$ fixing every coordinate in $F$ must contain some $d_a$. Choose a centre $t\in F$ whose ball contains $a$. If $a=t$, then $d_a(t)=0\ne p(t)$. If $a\ne t$, the reciprocal-distance formula gives $d_a(t)>p(t)$, again a contradiction. Thus the image is closed and has cardinality $\mathfrak c$. $\blacksquare$

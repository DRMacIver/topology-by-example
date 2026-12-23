---
value: true
status: lean
lean: TopologyByExample.BetaHalfLineRemainder.fSpace
---
Let $H=[0,\infty)$, so that $X=\beta H\setminus H$. Let $f$ and $g$ be continuous real functions on $X$ whose cozero sets $U$ and $V$ are disjoint. We construct a continuous function on $\beta H$ which is $0$ on $U$ and $1$ on $V$. Then it is $0$ on $\overline U$ and $1$ on $\overline V$, so these closures are disjoint.

The space $X$ is closed in the compact Hausdorff space $\beta H$. By Tietze's theorem $|f|-|g|$ extends to a continuous function $h:\beta H\to\mathbb R$. It is positive on $U$ and negative on $V$. The sets
$$A=\{t\in H:t\ge1,\ h(t)\ge1/t\},\qquad B=\{t\in H:t\ge1,\ h(t)\le-1/t\}$$
are closed in $H$ and disjoint. As $H$ is normal, there is a continuous function $\varphi:H\to[0,1]$ which is $0$ on $A$ and $1$ on $B$. It extends to a continuous function $\Phi:\beta H\to[0,1]$.

Let $x\in U$. Choose $r\ge1$ with $h(x)>1/r$. The set $O=\{y\in\beta H:h(y)>1/r\}\setminus[0,r]$ is an open neighbourhood of $x$, since $[0,r]$ is compact. As $H$ is dense in $\beta H$, the point $x$ is in the closure of $O\cap H$. Every $t\in O\cap H$ satisfies $t>r$ and $h(t)>1/r>1/t$, so $t\in A$. Hence $\Phi(x)=0$. In the same way $\Phi=1$ on $V$. $\blacksquare$

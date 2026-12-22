---
value: true
status: lean
lean: TopologyByExample.DescendingTree.contractible
---
## Proof

For a finite set $s\subseteq\lambda$ let $s|n$ consist of its $n$ greatest elements, with $s|n=s$ if $|s|\le n$. If $|s|>n$, then $s'|n=s|n$, and the parent of $s|(n+1)$ is $s|n$. Say that $v_s$, $e_s$ and $p_s$ *belong to* $s$. Define maps $f_n,g_n\colon X\to X$ for $n\ge0$ as follows.

* The map $f_n$ fixes $v_s$ and $e_s$ for $|s|\le n$ and $p_s$ for $|s|<n$. Every other point belonging to a set $s$ goes to $v_{s|n}$.
* The map $g_n$ fixes every point belonging to a set with at most $n$ elements. Every other point belonging to a set $s$ goes to $e_{s|(n+1)}$.

*These maps preserve the order.* For $v_s<p_s$, each map fixes both points or sends both to the same point, except that $f_n$ fixes $v_s$ and sends $p_s$ to $v_s$ if $|s|=n$. Consider $x<e_s$ with $x\in\{v_s,v_{s'}\}$. If $|s|\le n$, all three points are fixed by both maps. If $|s|>n$, then $f_n$ sends all three to $v_{s|n}$. The map $g_n$ sends all of them to $e_{s|(n+1)}$ if $|s|>n+1$. If $|s|=n+1$, it sends $v_s$ and $e_s$ to $e_s$ and fixes $v_{s'}<e_s$.

*We have $f_n(x)\le g_n(x)$ and $f_{n+1}(x)\le g_n(x)$ for every $x$.* Let $x$ belong to $s$. If $|s|\le n$, then $g_n(x)=x$ and $f_{n+1}(x)=x$. In this case $f_n(x)=x$ too, except that $f_n(p_s)=v_s\le p_s$ if $|s|=n$. If $|s|>n$, then $g_n(x)=e_{s|(n+1)}$. The point $f_n(x)=v_{s|n}$ is below it, because $s|n$ is the parent of $s|(n+1)$. Finally $f_{n+1}(x)$ is $v_{s|(n+1)}$, or it is $e_s=e_{s|(n+1)}$ if $x=e_s$ and $|s|=n+1$.

*The homotopy.* Define $H\colon X\times[0,1]\to X$ by $H(x,0)=x$, and for $k\ge1$
$$
H(x,\tfrac1k)=f_{k-1}(x),\qquad H(x,t)=g_{k-1}(x)\quad\text{if }\tfrac1{k+1}<t<\tfrac1k .
$$
We show that $H$ is continuous at $(x,t)$. Every neighbourhood of $H(x,t)$ contains all points above $H(x,t)$, and the points $y\ge x$ form a neighbourhood of $x$. So it is enough to show that $H(y,u)\ge H(x,t)$ for $y\ge x$ and $u$ near $t$. If $t$ lies strictly between $1/(k+1)$ and $1/k$, this holds because $g_{k-1}$ preserves the order. If $t=1/k$, then for $u$ near $t$ the point $H(y,u)$ is $f_{k-1}(y)$, $g_{k-1}(y)$ or $g_{k-2}(y)$, the last only if $k\ge2$. All of these are at least $f_{k-1}(y)\ge f_{k-1}(x)$. Finally let $t=0$, and let $x$ belong to $s$. Every $y\ge x$ belongs to a set with at most $|s|+1$ elements. So $f_n(y)=g_n(y)=y$ for $n\ge|s|+2$, and $H(y,u)=y\ge x$ for all sufficiently small $u$.

Since $H(x,1)=f_0(x)=v_\varnothing$ for every $x$, the identity is homotopic to a constant map. $\blacksquare$

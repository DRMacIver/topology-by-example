---
value: true
status: lean
lean: instance
---
Suppose that a sequence $(a_m)$ converges to a point $z\in Y$ and is not eventually equal to $z$. Topological terms refer to the auxiliary topology, except where the space $Y$ is mentioned. Write $z=(t_0,x_0)$.

*Choice of the terms.* The space $Y$ is [Hausdorff](urysohn.md). So a finite set that does not contain $z$ contains only finitely many terms of the sequence. Let $F$ be the set of all points $(s,x)$ with $x\ne b$ such that $t_0$ extends $s^\frown(x,n)$ for some $n$. This set is finite and does not contain $z$. If $z\ne p$, then also only finitely many terms are equal to $p$. So there are infinitely many $m$ for which $a_m=(s_m,x_m)$ with $x_m\ne b$, $a_m\ne z$ and $a_m\notin F$. Let $M$ be the set of these $m$.

*A sparse set of indices.* Call a set $S$ of indices *sparse* if $\{n:t^\frown(o,n)\in S\}\notin\mathcal U$ for every index $t$ and every $o$. Finite sets are sparse. Every infinite set $S$ of indices has an infinite sparse subset. If all sets $\{n:t^\frown(o,n)\in S\}$ are finite, then $S$ is sparse. Otherwise one of them is infinite, and we split it into two disjoint infinite sets. One of the two does not belong to $\mathcal U$, and the corresponding indices $t^\frown(o,n)$ form a sparse set. Hence there is a sparse set $S$ such that $s_m\in S$ for infinitely many $m\in M$. Let
$$P=\{(s,x):s\in S,\ x\ne b,\ (s,x)\ne z,\ (s,x)\notin F\}.$$
Then $a_m\in P$ for infinitely many $m$.

*The open set.* For each $x\ne b$ in $X$ choose an open neighbourhood $W_x$ of $x$ in $X$ with $b\notin\overline{W_x}$. This is possible, since $X$ is [Urysohn](../roy-lattice-upper/urysohn.md). Let $D$ be the union of $P$ and all sets
$$D_{s,x,n}=\{(t,y):t\text{ extends }s^\frown(x,n),\ y\in\overline{W_x}\}$$
with $(s,x)\in P$ and $n\in\mathbb N$. The point $p$ is not in $D$. We show that $U=Y\setminus D$ is open. Let $(t,x)\in U$, and let $o=*$ or $o=x$. Only finitely many indices $s^\frown(x',n)$ are extended by $t$. So the set $V$ of all $y\in X$ such that $y\notin\overline{W_{x'}}$ whenever $(s,x')\in P$ and $t$ extends $s^\frown(x',n)$ is open, and it contains $x$. Since $S$ is sparse, the set of all $n$ with $t^\frown(o,n)\notin S$ belongs to $\mathcal U$. Let $n$ be in this set and $y\in V$. Then $(t^\frown(o,n),y)\notin P$. Suppose that $(t^\frown(o,n),y)$ is in $D_{s,x',n'}$ for some $(s,x')\in P$. By the choice of $V$ the index $t$ does not extend $s^\frown(x',n')$. So $t^\frown(o,n)=s^\frown(x',n')$. Hence $s=t$ and $x'=o=x$, and $(t,x)\in P$, a contradiction. So $U$ is open.

The point $z$ belongs to $U$. Indeed, $z\notin P$. If $z\in D_{s,x,n}$ with $(s,x)\in P$, then $t_0$ extends $s^\frown(x,n)$, and so $(s,x)\in F$, a contradiction.

*Conclusion.* We show that no point $(s,x)\in P$ belongs to the interior $G$ of $\overline U$. Suppose that $(s,x)\in G$. Since $G$ is open, $(s^\frown(x,n),x)\in G$ for some $n$. The set of all $(t,y)$ such that $t$ extends $s^\frown(x,n)$ and $y\in W_x$ is open, it contains the point $(s^\frown(x,n),x)$, and it is contained in $D_{s,x,n}$. So it is disjoint from $U$. This contradicts $(s^\frown(x,n),x)\in\overline U$.

The set $G$ is an open neighbourhood of $z$ in $Y$, and $a_m\notin G$ for infinitely many $m$. So $(a_m)$ does not converge to $z$, a contradiction. $\blacksquare$

---
value: true
status: lean
lean: instance
---
The least neighbourhoods of vertices and bridges are connected, since
any relatively open set containing the central point contains the whole
neighbourhood.

Let $U$ be an open neighbourhood of $p$. Only finitely many levels can
lack a bridge in $U$. Otherwise split the missing levels into two
infinite sets. At least one, say $D$, lies outside $\mathcal G$, but
$U$ must then contain $e(n,D_n)$ for almost all $n\in D$.

Choose $N$ so that every level $n\ge N$ has a bridge in $U$. Retain
$p$, all vertices $v_n$ with $n\ge N$, and all bridges in $U$ at
these levels. This gives an open neighbourhood inside $U$. In any
separation, consecutive retained vertices lie on the same side since
the side containing a bridge must contain both endpoints. Thus all
vertices and bridges are on the same side, and $p$ lies on that side
as well since the vertices converge to $p$. $\blacksquare$

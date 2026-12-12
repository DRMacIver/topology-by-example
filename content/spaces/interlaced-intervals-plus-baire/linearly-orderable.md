---
value: false
status: lean
lean: TopologyByExample.PolishInterlace.not_orderable_baire
---
In fact no disjoint sum containing the
[interlaced intervals](../interlaced-intervals/index.md) $S$ as a
summand admits a compatible linear order $\prec$. Suppose it did.
Reverse the order if necessary so that $-1\prec 0$. Choose a convex open
neighbourhood $V$ of $0$ contained in $S\cap(-1,1)$ and above $-1$ in
the order $\prec$. Each positive real in $V$ follows $0$, since the
connected set $[-1,0]$ is convex for $\prec$. Conversely any negative
$x\in V$ precedes $0$, since otherwise the connected interval $[-1,x]$
would contain $0$.

Let $K$ be the union of the displayed closed intervals defining $S$, including $[-1,0]$.
Choose a positive $c\in K\cap V$, then a positive $q\in V\setminus K$
with $q\prec c$. Both choices are possible since the two kinds of intervals
accumulate at $0$ and the open ray below $c$ contains $0$.
By compactness $K$ has a first point $p$ after $q$ in the order $\prec$.
Every point between $q$ and $c$ belongs to $V$ and is positive. Hence $K$
is a neighbourhood of $p$. A basic neighbourhood of $p$ contained in $K$
has a lower endpoint $x$ at or above $q$, which must be the immediate
predecessor of $p$ since no point of $K$ lies strictly between $q$ and $p$.

Thus $x$ is positive and outside $K$, so it lies in a real open interval
contained in $S\setminus K$. Choose $a<x$ in that interval. Connectedness
makes $[a,x]$ convex for $\prec$. Since $p$ is outside $[a,x]$, this
forces $a\prec x$. The open order interval from $a$ to $p$ is now a
neighbourhood of $x$ contained in $[a,x]$, impossible since points of $S$
approach $x$ from the right. $\blacksquare$

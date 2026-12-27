---
name: 'A neighbourhood base of $G_\delta$ images gives the strong Choquet property'
kind: general
status: lean
lean: TopologyByExample.GDeltaResponses.strongly_choquet
concerns:
  properties: [strongly-choquet, locally-compact, t2]
---
## Statement

Let $f\colon X\to Y$ be a continuous injection into a locally compact
Hausdorff space. If each point of $X$ has a neighbourhood base of sets
$V$ with $f[V]$ a $G_\delta$ subset of $Y$, then $X$ is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

If $X$ is empty, there is no legal first move. Otherwise, for each
marked neighbourhood $p=(x,U)$ choose a neighbourhood $V(p)$ of $x$
inside $U$ and open sets $W(p,j)$ in $Y$ with
$$
f[V(p)]=\bigcap_{j\ge0} W(p,j).
$$

*The replies.* At inning $n$, with marked move $p_n=(x_n,U_n)$,
form the open set
$$
O_n=\bigcap_{i,j<n} W(p_i,j).
$$
If $f(x_n)\in O_n$, choose a compact neighbourhood $K_n$ of $f(x_n)$
inside $O_n$. Return $R_n=V(p_n)\cap f^{-1}[K_n]$, a neighbourhood
of $x_n$ contained in $U_n$. On any other history return $V(p_n)$.
In a legal play $x_n$ lies in every earlier reply and hence in
every earlier $V(p_i)$, so the compact choice always applies.

*The common point.* The sets $\overline{f[R_n]}$ are nonempty,
nested and compact, since each is closed in $K_n$. A point $y$ of
their intersection belongs to every $W(p_i,j)$ by taking $n$ larger
than both indices. Thus $y$ belongs to every $f[V(p_i)]$.
Injectivity gives a single preimage in all $V(p_i)$, hence in all
$U_i$. $\blacksquare$

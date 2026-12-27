---
name: 'A strong development from collectionwise Hausdorff reflection'
kind: general
concerns:
  properties: [first-countable, t1, collectionwise-hausdorff, metrizable]
status: lean
lean: TopologyByExample.MooreGraphs.Reflection.metrizable
---
## Statement

Assume [$R(\kappa)$](moore-graph-moore-failure.md) for an
infinite cardinal $\kappa$. A first countable $T_1$ space $X$
is metrizable if all its subspaces of size at most $\kappa$
are metrizable.

## Proof

By the [countable test](moore-graph-countable-regularity.md),
$X$ is regular. At each $x$ take a decreasing open local
basis $V(x,k)$. For $d=(x,m)$ let $U_d=V(x,m)$ and choose
a closed neighbourhood $K_d$ of $x$ inside $U_d$. Write
$W(d,s)=K_d\cap V(x,s)$.

Use a [bipartite matrix](moore-graph-matrix.md) with
$X\times\mathbb N$ on each side. For $d=(x,m)$ on the left
and $r=(y,n)$ on the right record $(s,k)$ when
$$
s\le n,\qquad W(d,s)\cap V(y,k)\ne\varnothing,\qquad
V(y,k)\setminus U_d\ne\varnothing.
$$
Each matrix is finite. If $y\in U_d$, sufficiently late
$V(y,k)$ lie in $U_d$. Otherwise they eventually miss $K_d$.

Take at most $\kappa$ labels on each side. Form a subspace
$Z$ containing their centres and, for every recorded pair on
these labels, one point of the intersection and one point
of the difference. This uses at most $\kappa$ points,
so take a compatible metric on $Z$.

At $r=(y,n)$ choose $g(r)$ so that $V(y,g(r))\cap Z$ lies in
the ball of radius $1/(n+1)$ about $y$. At $d=(x,m)$ take
$\varepsilon>0$ with $B_Z(x,\varepsilon)\subseteq U_d$ and
choose $f(d)$ with
$$
W(d,f(d))\cap Z\subseteq B_Z(x,\varepsilon/3),\qquad
1/(f(d)+1)<\varepsilon/3.
$$
If a recorded pair reached both cutoffs, we would have
$n\ge s\ge f(d)$. The first chosen point is within
$\varepsilon/3$ of $x$, and both chosen points are within
$1/(n+1)$ of $y$. The second is therefore within
$\varepsilon/3+2/(n+1)<\varepsilon$ of $x$, contrary to
its choice outside $U_d$.

The [matrix theorem](moore-graph-matrix.md) gives global
cutoffs $f,g$. Put
$$
G_n(y)=V\bigl(y,\max\{n,g(y,0),\ldots,g(y,n)\}\bigr).
$$
These open neighbourhoods decrease. For $d=(x,m)$ put
$s=f(d)$. For $n\ge s$, any $G_n(y)$ meeting $W(d,s)$
lies in $U_d$, since otherwise its index and $s$ would
form a forbidden pair. Increase $n$ so that
$G_n(x)\subseteq W(d,s)$. Thus every $G_n(y)$ meeting
$G_n(x)$ lies in $U_d$. This is a
[strong development](moore-graph-strong-development.md),
giving a compatible metric. $\blacksquare$

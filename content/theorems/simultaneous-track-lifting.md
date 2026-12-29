---
name: Realizing homotopies of finitely many tracks by an isotopy loop
kind: general
concerns:
  properties: [metrizable]
status: lean
lean: TopologyByExample.FixedPointIndex.Tracks.match_square
---
## Statement

Let $I=[0,1]$ and let $X$ be a metric space. For each index $i$ in a
finite set let $e_i:\mathbb R^m\to X$ be an open embedding and let
$u_i:I^2\to\mathbb R^m$ be continuous. Put
$P_i(a,t)=e_i(u_i(a,t))$. Suppose that

* $P_i(a,0)$ and $P_i(a,1)$ are independent of $a$,
* for every $(a,t)$ the points $P_i(a,t)$ are pairwise distinct.

Then there is an isotopy $L_t$ of $X$ with $L_0=L_1=\mathrm{id}$
and $L_t(P_i(0,t))=P_i(1,t)$ for every $i,t$. Both $L_t(x)$ and
$L_t^{-1}(x)$ are jointly continuous in $(t,x)$.

## Proof

Fix $a$. We first match the paths at $a$ to those at a nearby
parameter $b$. For each $i$ put $c_t=u_i(a,t)$. For every $j\ne i$
the inequality
$$
 e_i(c_t+v)\ne P_j(b,t)
$$
holds for all $t$ when $(b,v)=(a,0)$. By compactness of $I$ and
finiteness of the index set there is a radius $r>0$ such that,
for all sufficiently close $b$, the inequality holds for every $t$,
every $j\ne i$ and all $v$ with $\|v\|<r$. Thus the moving ball of radius $r$ about
$c_t$ misses all the other source and target paths in the chart
at the corresponding times.

Make $b$ close enough to have
$\|w_t\|\le1/2$ for all $t$, where $w_t=(u_i(b,t)-c_t)/r$.
Use the coordinate maps
$$
 T_t(x)=x+\max\{0,r-\|x-c_t\|\}w_t.
$$
They take $c_t$ to $u_i(b,t)$, fix the complement of the open
moving ball and are the identity at both endpoints in time.
The added term is Lipschitz with constant at most $1/2$, so
$T_t(x)=y$ has a unique solution by the contraction principle.
The continuous bijection $(t,x)\mapsto(t,T_t(x))$ is the identity
off a compact set and hence a homeomorphism.

Transport through $e_i$ and extend by the identity outside the
chart. Each such isotopy fixes every other source and target point
at the corresponding time. Taking $b$ close enough for all indices
and composing gives the desired matching from $a$ to $b$.

The set of $a$ admitting a matching from zero contains zero and is
open and closed in $I$. Indeed a matching for one of two nearby
parameters gives one for the other by composition with the local
matching or its inverse. Thus $1$ belongs to this set.
$\blacksquare$

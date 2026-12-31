---
name: Mixed projections on a graph carried by finitely many affine flats
kind: general
status: lean
lean: TopologyByExample.FixedPointIndex.OnFlats.choose_coordinates
---
## Statement

Equip $V=\mathbb R^m$ with the maximum norm and number its coordinates
from $0$ to $m-1$. Let $K\subseteq V$ and $b\colon V\to V$ be such that
the graph of $b$ over $K$ is contained in a finite union of affine
subspaces of dimension at most $k$, where $2k<m$.

Given $0<\eta\le 1/2$, there is a linear automorphism $E$ of $V$
with $\|E-I\|\le\eta$ and $\|E^{-1}\|\le2$ having the following property.
Write
$$
M_i(x)=Ex+(b_0(x),\ldots,b_{i-1}(x),0,\ldots,0)
\qquad(0\le i\le m).
$$
For each $i<m$, only finitely many $x\in K$ admit a distinct $y\in K$
such that $M_i(x)$ and $M_i(y)$ agree outside coordinate $i$.
If $2k+1<m$, there are no such $x$.

## Proof

Write $E=I+D$. For $(u,v)\in V\times V$ let $P_i(u,v)$ have components
$$
u_j+D_j u+\begin{cases}v_j & j<i,\\0&j>i,\end{cases}
\qquad j\ne i,
$$
where $D_j$ is the $j$th row of $D$. Thus $P_i(x,b(x))$ is the
projection of $M_i(x)$ omitting coordinate $i$.

*Choosing the rows.* For each ordered pair $a+A,c+C$ of supporting
affine subspaces of the graph put
$$
S=A+C,\qquad T=S+\mathbb R(a-c).
$$
These spaces have dimensions at most $2k$ and $2k+1$ respectively.
Form a list consisting of $S$, $T$ and the intersections of $T$ with
each coordinate hyperplane $v_j=0$, for all the pairs. Keep only
the spaces of dimension less than $m$.

Choose the rows of $D$ in turn. For each space on the list and each
$i\ne j$, consider the vectors in that space killed by the rows of
$P_i$ already chosen. If one of them has $u\ne0$, choose such a
vector. Asking that the next row of $P_i$ be nonzero on it excludes
one proper affine hyperplane of choices of $D_j$. Finitely many such
hyperplanes cannot fill the ball of radius $\eta$, so take $D_j$
in that ball and outside them all.

For each $i$, every one of the $m-1$ rows of $P_i$ lowers the dimension
of the remaining space of solutions unless all its vectors already
have $u=0$. Thus on every listed space $P_i(u,v)=0$ implies $u=0$.
The row bounds give $\|D\|\le\eta$, hence
$\|Ex\|\ge(1-\eta)\|x\|$. This proves invertibility and the norm bounds.

*Counting coincidences.* Fix $i$ and an ordered pair of supporting
affine subspaces. Suppose two graph points on the respective subspaces
have difference $d=(u,v)$ with $u\ne0$ and $P_i d=0$. Since $d\in T$,
we must have $\dim T=m=2k+1$. In particular $\dim S=2k$ and
$A\cap C=0$.

We claim $P_i$ is injective on $S$. Any kernel vector there has
the form $(0,w)$ by construction. If $w_j\ne0$, the space
$T\cap\{v_j=0\}$ is proper in $T$ and so was on the list. It contains
the kernel vector $w_jd-v_j(0,w)$ with nonzero first component,
which is impossible.

Any two differences for this pair giving a coincidence differ by
a kernel vector in $S$, so the differences are equal. The change
in either of the two points must then lie in $A\cap C=0$.
Thus each ordered pair contributes at most one ordered coincidence.
There are only finitely many pairs, and if $2k+1<m$ the dimension
condition on $T$ already excludes every coincidence. $\blacksquare$

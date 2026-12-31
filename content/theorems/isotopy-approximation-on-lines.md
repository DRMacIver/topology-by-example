---
name: Approximating maps on finitely many lines by ambient isotopies
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.OnLines.approximate_by_isotopy
---
## Statement

Equip $\mathbb R^m$ with the maximum norm, with $m\ge 4$.
Let $G$ be a [compact](../properties/compact.md) subset of a finite
union of affine lines. Suppose $f\colon G\to\mathbb R^m$ is continuous,
$\|f(x)-x\|\le A$ throughout $G$ for some $A\ge 0$, and
$$
f(x)\ne x\quad\Longrightarrow\quad
\|x\|\le 1/8\ \text{ and }\ \|f(x)\|\le 1/8.
$$

For every $\varepsilon>0$ there is an isotopy $H_t$ of $\mathbb R^m$
starting at the identity, fixing every point of norm at least one,
such that
$$
\|H_t(y)-y\|\le 2A\qquad(y\in\mathbb R^m,\ 0\le t\le 1),\qquad
\|H_1(x)-f(x)\|<\varepsilon\qquad(x\in G).
$$
Each $H_t$ is a homeomorphism, and $H_t(y)$ and $H_t^{-1}(y)$ are
continuous in $(t,y)$.

## Proof

Write $a(x)=f(x)-x$ and put $\eta=\min(1/16,\varepsilon/4)$.
We may assume $G$ is nonempty.

*Approximation on lines.* We first approximate $a$ on $G$ by a
continuous $b\colon\mathbb R^m\to\mathbb R^m$ satisfying
$$
\|b(x)-a(x)\|<\eta,\qquad \|b(x)\|\le\|a(x)\|\qquad(x\in G),
$$
whose graph over $G$ lies in finitely many affine lines.

For each coordinate $g$ of $a$, choose $L>0$ so that
$g(z)+L\|y-z\|>g(y)-\eta/2$ for all $y,z\in G$. Uniform continuity
suffices for pairs close together, and boundedness gives the claim for
all other pairs by taking $L$ large. At $y=z$ the expression is less
than $g(y)+\eta/2$, so by compactness one can take finitely many $z$
such that the minimum over them is within $\eta/2$ of $g$ on $G$.
Reduce the absolute value of this minimum by $\eta/2$, stopping at
zero and retaining the sign. This gives the required estimates.
In the maximum norm each function in the minimum selects among
finitely many affine formulas. Taking the minimum and reducing the
absolute value preserve this property. Along each line containing
part of $G$, each choice of formulas for all the coordinates
therefore gives a line in the graph space.

*Choosing coordinates.* We find a linear map $D$ of norm at most
$\eta$ such that, writing $E=I+D$, we can add $b(x)$ to $Ex$ one
coordinate at a time. We want the other coordinates at each step to
determine $x\in G$.

For each pair of lines in the graph space, differences of their points
lie in the span of the two directions and the difference of the
basepoints. For each such space $M$ of dimension at most three and
each coordinate $i$ impose the following linear equations on $(u,v)\in M$,
one for each $j\ne i$,
$$
u_j+D_j u+\begin{cases}v_j & j<i,\\ 0 & j>i\end{cases}=0,
$$
where $D_j$ is row $j$ of $D$. We require that every solution have
$u=0$. Applied to differences $(x-y,b(x)-b(y))$, this gives exactly
the desired implication at step $i$.

Choose the rows successively. For each $M,i$ with $i\ne j$, if the
solutions of the equations already imposed contain a vector with
$u\ne 0$, select one. Requiring this vector to fail the next equation
excludes just one proper affine hyperplane of choices for $D_j$.
Finitely many such hyperplanes have dense complement, so choose
$D_j$ outside them all with norm less than $\eta$. Each equation now
lowers the dimension unless all the remaining solutions already have
$u=0$. Since $m-1\ge 3$, this proves the requirement. The bound on
the row norms gives the bound on $D$, so $E$ is invertible and
$\|E^{-1}\|\le 2$.

*Adding one coordinate.* Just before step $i$ let $z$ be the vector
of the other coordinates. This projection is an embedding of the
compact set $G$. On its image the old coordinate $u=(Ex)_i$ and
the desired change $w=b_i(x)$ are therefore continuous functions of
$z$. We have $|w|\le\min(A,1/4)$. If $w\ne 0$, then $a(x)\ne 0$, so
$$
\|Ex\|\le (1+\eta)/8\le 1/6,\qquad
\|Ex+b(x)\|\le 1/8+\eta/8+\eta\le 1/4.
$$
Consequently $|u|\le 1/6$ and $\|z\|\le 1/4$ at all such points.

Clamp $u$ to $[-1/6,1/6]$ and extend the resulting function and
$w$ continuously over the base $\mathbb R^{m-1}$, retaining the
bounds by Tietze's extension theorem. Multiply the extension of $w$
by a continuous cutoff in $[0,1]$, equal to one for $\|z\|\le 1/4$
and zero for $\|z\|\ge 1/2$. Write $s,v$ for the resulting functions.
The isotopy
$$
(r,z)\longmapsto
\bigl(r+t\max(1-3|r-s(z)|,0)\,v(z),z\bigr)
$$
adds exactly $w$ at the prescribed points when $t=1$, including
where $w=0$. It fixes points of norm at least $1/2$ and moves
each point by at most $A$. Along each fibre the added term has
Lipschitz constant at most $3/4$, so each fibre map is injective
and is onto by the intermediate value theorem. The inverses are
jointly continuous since the map retaining $t$ as an extra
coordinate is a continuous bijection with bounded displacement on
a proper metric space, hence is proper.

*Composition.* Compose these isotopies in coordinate order, all at
time $t$, to obtain $F_t$. Each coordinate changes at most once,
so the total displacement is at most $A$, and $F_1(Ex)=Ex+b(x)$
on $G$. Put $H_t=E^{-1}F_tE$. This gives the claimed support and
size bounds, and on $G$
$$
\|H_1(x)-f(x)\|
\le 2\|b(x)-Ea(x)\|
\le 2\bigl(\|b(x)-a(x)\|+\eta\|a(x)\|\bigr)
< 2(\eta+\eta/4)<\varepsilon.
$$
$\blacksquare$

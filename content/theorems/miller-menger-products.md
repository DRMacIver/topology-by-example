---
name: Menger products from simultaneous approximation
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.menger_product_of_miller
concerns:
  properties: [menger, regular, second-countable]
  operators: [product]
references:
  - source: zdomskyy-2018-menger
    locator: 'Theorem 1.1'
    note: 'The product theorem in the Miller model. The proof here uses three explicit combinatorial assumptions.'
---
## Statement

Assume [reaping and grouping](miller-menger-pointwise-bounds.md)
and the following *simultaneous approximation* principle.

To each sequence $a=(a_n)_{n\in\mathbb N}$ of subsets of $\mathbb N$
assign a family $F(a)\subseteq\mathbb N^{\mathbb N}$ of cardinality at
most $\aleph_1$. For every such assignment there is a function
$d\in\mathbb N^{\mathbb N}$ with the following property. For every
$z\subseteq\mathbb N$ there is a sequence $a$ such that for each
$b\in F(a)$ some $n$ satisfies
$$
 b(n)<d(n)
 \quad\text{and}\quad
 \forall j<b(n),\quad (j\in z\ \Longleftrightarrow\ j\in a_n).
$$

If $X$ and $Y$ are [regular](../properties/regular.md),
[second countable](../properties/second-countable.md) and
[Menger](../properties/menger.md), then $X\times Y$ is Menger.

## Proof

The product is [second countable](product-second-countable.md), hence
[Lindelöf](second-countable-implies-lindelof.md). Given a sequence of
open covers, take a nonempty countable subcover of each, adding a member
if necessary. List it with repetitions allowed. Let $W(n,k)$ be the
union of the first $k+1$ members of the $n$th list. It suffices to
find $d$ such that the sets $W(n,d(n))$ cover $X\times Y$.

*Recording the two coordinates.* Take countable bases $(U_i)$ of $X$
and $(V_i)$ of $Y$, adjoining the empty set and allowing repetitions.
Use a subset $z$ of $\mathbb N$ to record a point $(x,y)$ by putting
$2i\in z$ exactly when $x\in U_i$ and $2i+1\in z$ exactly when $y\in V_i$.

For any $c\subseteq\mathbb N$ and $r\in\mathbb N$, let $C_X(c,r)$
be the intersection, over all $2i<r$, of $\overline{U_i}$ if $2i\in c$
and $X\setminus U_i$ otherwise. Define $C_Y(c,r)$ using $V_i$ and
$2i+1$. These sets are closed and decrease as $r$ increases.
If $c$ agrees with $z$ below $r$, then
$(x,y)\in C_X(c,r)\times C_Y(c,r)$.

If $x'$ belongs to every $C_X(c,r)$, each neighbourhood of $x'$
contains some $C_X(c,r)$. Indeed, by regularity choose $U_i$ containing
$x'$ with closure inside the neighbourhood. Then $2i\in c$, since
otherwise $C_X(c,2i+1)$ excludes $x'$. Hence $C_X(c,2i+1)$ lies in
that closure. The same argument with odd indices works in $Y$.

*Choosing the required lengths.* Fix a sequence $a$. When the sets
$C_X(a_n,r)$ have empty intersection over $r$, put
$$
 h_x(n)=\min\{r:x\notin C_X(a_n,r)\}.
$$
When they have a common point put $h_x(n)=0$ for every $x$.
The sublevel set at $r$ is the complement of $C_X(a_n,r)$ in the
first case and all of $X$ in the second. The
[pointwise bound theorem](miller-menger-pointwise-bounds.md)
gives a family $F_X$ of at most $\aleph_1$ functions such that each
$h_x$ is bounded at every coordinate by some member of $F_X$.
Define $h_y$ and obtain $F_Y$ in the same way from the sets $C_Y(a_n,r)$.

If both decreasing families at $n$ have common points, choose one
in each factor. Some $W(n,j)$ contains the pair, hence contains a
product of neighbourhoods of the two points. Each neighbourhood contains
the corresponding closed set for all sufficiently large $r$. Choose
$k(n)\ge j$ large enough for both. Since $W(n,j)\subseteq W(n,k(n))$,
$$
 C_X(a_n,k(n))\times C_Y(a_n,k(n))\subseteq W(n,k(n)).
$$
In all other cases put $k(n)=0$. Let $F(a)$ consist of the pointwise
maxima of $k,f,g$ for $f\in F_X$ and $g\in F_Y$. There are at most
$\aleph_1$ such maxima.

*Covering the product.* Apply simultaneous approximation to this
assignment and take the resulting $d$. For a point $(x,y)$ choose
$a$ for its code $z$. Choose $f$ and $g$ bounding $h_x$ and $h_y$,
respectively, and let $b$ be the corresponding maximum. At the
index $n$ given by approximation, the point lies in
$C_X(a_n,b(n))\times C_Y(a_n,b(n))$. Since $b(n)$ bounds both
heights, neither family can have empty intersection. As $k(n)\le b(n)$,
the point belongs to the larger product of closed sets at $k(n)$
and hence to $W(n,k(n))\subseteq W(n,d(n))$. $\blacksquare$

---
name: A linear order from the cut points of a homogeneous space
kind: general
status: lean
lean: TopologyByExample.HomogeneousOrder.exists_order_of_uncountable
concerns:
  properties: [connected, homogeneous, separable, t1, has-cut-point, countable, baire]
---
## Statement

Let $X$ be an uncountable [separable](../properties/separable.md)
[homogeneous](../properties/homogeneous.md) [$T_1$](../properties/t1.md)
space with a [cut point](../properties/has-cut-point.md). Then $X$
admits a linear order whose graph $\{(x,y):x\leq y\}$ is closed in
$X^2$. Every open ray is nonempty and connected in the original topology.
The order topology is therefore coarser than or equal to the given topology.

The result also holds when $X$ is assumed [Baire](../properties/baire.md)
in place of uncountable.

## Proof

The [two components](homogeneous-spaces-cut-point-punctures.md) of each
puncture $X\setminus\{p\}$ are open in $X$. Call them the *sides* at
$p$. Each has $p$ in its closure, since otherwise it would be clopen.
Thus adjoining $p$ to either side preserves connectedness. We say that
$p$ separates two points if they lie on opposite sides at $p$.

Two intersecting sides $U,V$ at $p,q$ are nested whenever their opposite
sides also intersect. If $q\notin U$, connectedness gives $U\subseteq V$,
and similarly for $p\notin V$. If $q\in U$ and $p\in V$, adjoining
$p$ to the opposite side of $U$ gives a connected set containing $p$
and missing $q$. It lies in $V$, contradicting the intersection of
the opposite sides.

### Separating pairs

Suppose some pair of distinct points has no separator. By homogeneity
every $p$ has such a partner $q$. Name the sides at $p$ and $q$ by
$L,R$ and $A,B$ respectively, with $q\in R$ and $p\in A$. Then
$B\subseteq R$, since $B\cup\{q\}$ misses $p$. Also $A\cap R$
is nonempty since $p\in A\cap\overline R$. From a fixed countable
dense set choose
$$
a\in L,\qquad b\in A\cap R,\qquad c\in B.
$$

The triple determines $p$. Indeed, suppose a different point $p'$ gives
the same triple, with sides $L',R'$ at $p'$. Then $b,c\in R'$, so
$q\in R'$ by connectedness. Since $p'$ cannot separate $p$ and $q$,
we have $p\in R'$ too. Likewise $p'\in R$. But then the connected
set $L\cup\{p\}$ lies in $R'$, contradicting $a\in L\cap L'$.
Thus $X$ would be countable.

### Separating triples

If $a,b$ are on the same side at $p$, some point separates $p$ from
both of them. To see this, call a side *far* if $p$ belongs to the
opposite side. Every point other than $p$ belongs to some far side by
the result for pairs. Let $U$ be the union of the far sides containing
$a$. Any far side meeting $U$ lies in $U$, by nesting. Thus $U$ is
clopen in $X\setminus\{p\}$, so it contains $b$.

Of any three distinct points $a,b,c$, one separates the other two.
Otherwise, at each $p$ at least two of the three are on the same side.
For $p$ among the three this is our supposition. For any other $p$
there are only two sides. By the previous paragraph, $p$ belongs to
an open side $W$ of some cut whose opposite side contains two of
$a,b,c$.

Let $E$ be the union of all sides containing $a$ with $b,c$ on the
opposite side. It contains $a$ but misses $b$. If $p\notin E$ then
the side $W$ just found cannot contain $a$. For any side $V$ contributing to
$E$, the sides opposite $V$ and $W$ share at least one of $b,c$. If
$V$ meets $W$ they are therefore nested. Neither inclusion
is possible since $a\notin W$ and $p\notin E$. Thus $E$ is clopen,
a contradiction.

### Orienting the cuts

Fix a point $o$ and label its sides left and right. At any other point
$x$, label the sides so that $o$ lies on the right at $x$ exactly when
$x$ lies on the left at $o$.

Suppose $x,y$ are each on the left at the other. Neither can be $o$.
If $o$ is on the right at $x$, adjoining $x$ to its left side gives a
connected set missing $o$, so both $x,y$ are on the left at $o$.
Thus $o$ is on the right at $y$ too. But these two right sides are
disjoint, since the right side at $x$ together with $x$ misses $y$
and lies on the left at $y$. Similarly $o$ cannot lie on the right at
$y$. Then $o$ is on the left at both, and both lie on the right at
$o$. None of the three separates the other two, a contradiction.
The same reasoning rules out mutual right membership.

Put $x<y$ when $x$ lies on the left at $y$, equivalently when $y$
lies on the right at $x$. This compares every distinct pair. If
$x<y<z$, the left side at $y$ together with $y$ misses $z$ and lies on
the left at $z$, giving transitivity. Thus the open rays of this order
are precisely the sides. A separator of $x<y$ lies strictly between
them. For such a separator $z$ the product of the left and right sides
at $z$ is an open neighbourhood of $(x,y)$ contained in the strict
order relation. Hence the non-strict order has closed graph.

Finally, a connected Baire $T_1$ space with a cut point is uncountable
by the [puncture argument](homogeneous-spaces-cut-point-punctures.md).
$\blacksquare$

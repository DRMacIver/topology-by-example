---
name: Ordering a compact relation with no chain of three arrows
kind: general
concerns: {properties: [normal, t1, compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.PlaneReturns.order_of_no_three
---
## Statement

Let $X$ be a [normal](../properties/normal.md)
[$T_1$](../properties/t1.md) space and let $R$ be a
[compact](../properties/compact.md) subset of $X\times X$.
Write $x\to y$ if $(x,y)\in R$. Suppose there is no chain
$x\to y\to z\to w$, even with repetitions.

Let $L,H\subseteq X$ be disjoint compact sets such that no arrow
ends in $L$ or starts in $H$. There is a continuous
$r\colon X\to[0,2]$ equal to $0$ on $L$ and $2$ on $H$ such that
$$
 x\to y\quad\Longrightarrow\quad r(x)+1\le r(y).
$$

## Proof

Let $A$ and $B$ be the sets of initial and terminal points of
arrows, respectively. Let $E$ be the set of terminal points of
arrows starting in $B$. All three sets are compact by projection
from $R$ or its closed subset $R\cap(B\times X)$. An arrow
starting in $E$ would complete a chain of three. Thus
$A\cup L$ and $E\cup H$ are disjoint closed sets. Choose a
continuous $u\colon X\to[0,1]$ equal to zero on the first and
one on the second by Urysohn's lemma.

Let
$$
 K=\{x:\text{ for some }y,\ x\to y\text{ and }u(y)\le 1/2\}.
$$
This is again compact by projection. It misses $B$, since all
arrows from $B$ end in $E$. Thus $K\cup L$ and $B\cup H$ are
disjoint closed sets. Choose a continuous $v\colon X\to[0,1]$
equal to zero on the first and one on the second.

Set $r=v+\min(1,2u)$. This takes the prescribed extreme
values. On an arrow
$x\to y$ we have $r(x)=v(x)$ and $r(y)=1+\min(1,2u(y))$. If
$u(y)\le 1/2$ then $x\in K$, so $v(x)=0$. Otherwise
$r(y)=2$ and $v(x)\le 1$. Both cases give the required gap.
$\blacksquare$

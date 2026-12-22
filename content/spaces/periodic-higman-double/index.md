---
name: The periodic double of the Higman order
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PeriodicDouble.nonempty}
  - {condition: finite-rational-homology, status: lean, lean: TopologyByExample.PeriodicDouble.finiteRational}
lean:
  type: TopologyByExample.PeriodicDouble.Space
  module: TopologyByExample.Spaces.PeriodicDoubleProfile
forms:
  subject: the periodic double of the Higman order
---
## Definition

Let $Q$ be the $161$-point order of the
[four-block complex](../higman-four-block-complex/index.md) with
its order reversed, and let $P\subseteq Q$ be block $0$. Thus $P$ is the
disjoint union of the six-point set $L=L_0$ and $C\times J$.
Give every order the topology whose open sets are its upper sets.

The order $P$ has the same fundamental group as its order complex. By the
[calculation for a block](../higman-four-block-complex/abelian-fundamental-group.md),
this is the group
$$
G=\langle a,s\mid sas^{-1}=a^2\rangle .
$$
Here $a$ is represented by the loop $v,z_1,z_2,z_3,v$ in $L$. The element $s$ is represented by
a loop which leaves $L$ through one end of $C\times J$ and returns through the other.

For $x\le y$ in $P$ put $e_0(x,y)=1$ if $x=(c,j)$ with
$j\in\{3,4\}$ and $y\in L$, and $e_0(x,y)=0$ otherwise. Put $u(x)=1$ if $x$ is one of
$(c_0,2),(c_0,3),(c_0,4)$, and $u(x)=0$ otherwise. Define
$$
e(x,y)=e_0(x,y)+u(y)-u(x).
$$

*The function $e$ takes only the values $0$ and $1$.* If $u(x)=1$, $u(y)=0$ and $x\le y$, then
$x$ is $(c_0,3)$ or $(c_0,4)$ and $y\in L$, so $e_0(x,y)=1$. If $u(x)=0$ and $u(y)=1$, then
$y\notin L$, so $e_0(x,y)=0$.

*If $x\le y\le z$, then $e(x,z)=e(x,y)+e(y,z)$.* It is enough to prove this for $e_0$. The set
$L$ is an upper set. The only points outside $L$ and above a point $(c,j)$ with
$j\in\{3,4\}$ have second coordinate $2$, $3$ or $4$, and those with second coordinate
$2$ are not comparable with $L$. No point with $j\in\{0,1,2\}$ lies below a point with
$j\in\{3,4\}$. These facts give the identity.

*Along a closed path of comparisons in $P$, the sum of $e$ over upward steps minus the sum over
downward steps is, up to a fixed sign, the exponent of $s$ in the class of the path.* The terms in $u$
cancel, and $e_0$ counts the passages between $L$ and the end of $C\times J$ containing $j=4$.

Order $T=P\times\mathbb Z$ by
$$
(x,m)\le(y,n)\iff x\le y\text{ and }n=m+e(x,y).
$$
Call $x\in P$ *low* if $e(x,y)=1$ for some $y\ge x$. Put $h(x,m)=2m$ if
$x$ is low and $h(x,m)=2m-1$ otherwise. Let $K$ be the
[Khalimsky line](../khalimsky-line/index.md) and define
$$
f:T\to Q\times K,\qquad f(x,m)=(x,h(x,m)).
$$

The map $f$ preserves order. Suppose that $(x,m)\le(y,n)$. If $e(x,y)=1$,
then $x$ is low and $y$ is not, since $e(y,z)=1$ would give $e(x,z)=2$.
Thus $h$ goes from $2m$ to $2m+1$. If $e(x,y)=0$ and $y$ is low, then so is $x$, and
$h$ is unchanged. In the remaining case $n=m$ and $y$ is not low, so
$h$ goes to $2m-1$ from $2m$ or from $2m-1$.

Take two disjoint copies $X_0,X_1$ of $Q\times K$ and one copy of $T$. A
set is open in the double $D$ if its traces $U_0,U_1,V$ are open in the
respective spaces and
$$
f^{-1}(U_0\cup U_1)\subseteq V.
$$

The *level* of $(q,k)\in X_i$ is $k$, and the level of $t\in T$ is $h(t)$.
Every point $z$ has a least open neighbourhood $N(z)$. For $z\in X_i$ it consists of the
points of $X_i$ above $z$ and of the points $t\in T$ with $f(t)\ge z$.
For $z\in T$ it consists of the points of $T$ above $z$. Comparable
points of $K$ differ by at most one, so the levels of the points in $N(z)$ differ
from that of $z$ by at most one. There are at most $2\cdot161+46=368$
points on each level.

## Description

This is a [countable](countable.md), [locally finite](locally-finite.md)
space with [finitely many orbits](finitely-many-orbits.md). It is
[aspherical](aspherical.md) with
[finitely generated](finitely-generated-fundamental-group.md) and
[torsion-free](torsion-free-fundamental-group.md) fundamental group.
Its [first homology vanishes](trivial-first-homology.md), while its
second integral homology is
[not finitely generated](finitely-generated-homology.md). The
[Euler characteristic](euler-characteristic-zero.md) is defined and
equals two.

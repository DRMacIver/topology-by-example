---
name: Long ray with two open copies and paired poles
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: classes-of-size-at-most-two, status: lean, lean: TopologyByExample.DoubleRay.Long.few}
lean:
  type: TopologyByExample.DoubleRay.Space (TopologyByExample.DoubleRay.Link.refl TopologyByExample.LongRay)
  module: TopologyByExample.Spaces.DoubleRayFew
forms:
  subject: the long ray with two open copies and paired poles
---
## Definition

To form $X$, let $L$ be the [long ray](../long-ray/index.md). Take three disjoint
copies of $L$, a base $B$ and two wings $W_0,W_1$, with points denoted
by $b(x)$ and $w_i(x)$ for $x\in L$. Adjoin two further points on each
side, the pair of poles $P_i$. Write $C_i=W_i\cup P_i$ for the cap on
side $i$. For $A\subseteq L$ put
$$
D(A)=b(A)\cup w_0(A)\cup w_1(A).
$$

An open set has open trace on each copy of $L$. Whenever it contains
$b(x)$ it must contain both $w_0(x)$ and $w_1(x)$, and whenever it meets
$P_i$ it must contain $C_i$. These conditions define a topology since
they are preserved by arbitrary unions and finite intersections.

At $b(x)$ a neighbourhood base consists of the bands $D(U)$ for open
neighbourhoods $U$ of $x$ in $L$. At $w_i(x)$ use $w_i(U)$ instead.
At either pole on side $i$ the least neighbourhood is $C_i$.
In particular the base is closed and each wing is open.

## Description

Every open cover has a subfamily of at most two members with
[dense union](weakly-lindelof.md).
The closed copy of the long ray prevents
[meta-Lindelöfness](meta-lindelof.md), although the space is
[countably compact](countably-compact.md). The space is
[semiregular](semiregular.md) and
[weakly contractible](weakly-contractible.md).

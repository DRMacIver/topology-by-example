---
name: 'A pair of tests for the monotone normality operator'
kind: general
concerns:
  properties: [monotonically-normal]
status: lean
lean: TopologyByExample.MonotoneContraction.Tests.hit
---
## Statement

Suppose a space has an operator $m$ as in the definition of
[monotone normality](../properties/monotonically-normal.md).
Let $U$ be open, let $r,s\in U$ and suppose $s\in m(r,U)$.

Say that $u,v$ **test** $a,b$ if there are disjoint open
neighbourhoods $P$ of $a$ and $Q$ of $b$ with
$$
u\in m(a,P),\qquad v\in m(b,m(b,Q)).
$$
If $u,v$ test $a,b$ and also $u\in m(r,U)$ and $v\in m(s,U)$, then
$a\in U$ or $b\in U$.

## Proof

Suppose $a,b$ both lie outside $U$. The intersection at $u$ forces
$r\in P$. The intersection at $v$ forces $s\in m(b,Q)$. Now
$s\in m(r,U)\cap m(b,Q)$ forces $r\in Q$, contradicting the
disjointness of $P$ and $Q$. $\blacksquare$

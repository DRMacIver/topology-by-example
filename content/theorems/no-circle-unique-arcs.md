---
name: Uniqueness of arcs without simple closed curves
kind: general
status: lean
lean: TopologyByExample.NoSimpleClosedCurve.range_eq
references:
- source: nadler-continuum-theory
  locator: 10.6–10.9, pp. 168–170
---
## Statement

A *simple closed curve* in a space $X$ is the image of a continuous injection
from the circle into $X$. An *arc* from $a$ to $b$ is the image of a continuous
injection $p:[0,1]\to X$ with $p(0)=a$ and $p(1)=b$.
In a Hausdorff space containing no simple closed curve, two arcs with the
same endpoints have the same image.

## Proof

Let $p,q:[0,1]\to X$ be the two injective parametrizations. Suppose that
$p(t)$ lies outside the image of $q$. The closed set
$$C=p^{-1}(q([0,1]))$$
contains $0$ and $1$. Let $l$ and $r$ be its nearest points to the left and
right of $t$. Then $l<t<r$, and $p((l,r))$ misses the image of $q$.
There are unique $u,v$ with $q(u)=p(l)$ and $q(v)=p(r)$. These parameters
are distinct because $p(l)\ne p(r)$.

Reparametrize $p|_{[l,r]}$ and the part of $q$ from $u$ to $v$ as paths
$P,Q:[0,1]\to X$ with the same ordered endpoints. Their images meet only
at those endpoints. The map on $[0,2]$ which follows $P(s)$ for
$0\le s\le1$ and $Q(2-s)$ for $1\le s\le2$ is continuous, agrees at
$0$ and $2$, and is injective on $[0,2)$. It therefore induces a continuous
injection from the circle obtained by identifying $0$ with $2$. This is a
contradiction. Hence the image of $p$ lies in the image of $q$. Exchanging
the roles of $p$ and $q$ gives the reverse inclusion. $\blacksquare$

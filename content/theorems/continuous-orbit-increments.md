---
name: Prescribing increments along orbits and values near isolated visits
kind: general
concerns: {properties: [normal, t1, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.OrbitTime.Leaves.relative
---
## Statement

Let $f$ be a homeomorphism of a [normal](../properties/normal.md)
[$T_1$](../properties/t1.md) space $X$ and let $A\subseteq K$ be closed
subsets of $X$. Suppose some $n\ge0$ has the property that
every $n+1$ successive terms of an orbit include a point outside
$K$. Suppose also that $f(A)$ and $f^{-1}(A)$ both miss $K$.

For any continuous $c,d:X\to\mathbb R$ there is a continuous
$r:X\to\mathbb R$ satisfying
$$
 r(f(x))-r(x)=c(x)\quad\text{near }K,\qquad
 r(x)=d(x)\quad\text{near }A.
$$

## Proof

Take the weight $b$ from the
[continuous time construction](continuous-orbit-time.md).
The finite cover used there is supplied by the hypothesis
on $n$. Put
$$
 r_0(x)=\sum_{j=1}^n c(f^{-j}(x))\prod_{i=1}^j b(f^{-i}(x)).
$$
As before the next summand vanishes, giving
$r_0(f(x))=b(x)(c(x)+r_0(x))$.

Choose a continuous $u:X\to[0,1]$ equal to one near $A$ and
zero near $f(K)\cup f^{-1}(K)$. This is possible by normality
since the two closed sets are disjoint. With $h=u(d-r_0)$ put
$$
 r(x)=r_0(x)+h(x)+h(f^{-1}(x)).
$$
Near $K$ both $h(f(x))$ and $h(f^{-1}(x))$ vanish. The change
therefore leaves the increment unchanged, and near $A$ it
gives $r=r_0+h=d$. $\blacksquare$

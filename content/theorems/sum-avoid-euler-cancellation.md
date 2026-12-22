---
name: One or two copies avoid cancellation of the Euler characteristic
kind: general
concerns:
  properties: [euler-characteristic-zero, homeomorphism-fixed-point-property,
    abelian-homeomorphism-group, rigid]
  operators: [sum]
status: lean
lean: TopologyByExample.HomeoGroups.avoid_cancellation
---
## Statement

Suppose $Y$ fails the property of
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md).
For every space $X$, at least one of
$$
X\sqcup Y,\qquad X\sqcup (Y\sqcup Y)
$$
also fails it.

The double $Y\sqcup Y$ admits a homeomorphism without fixed
points. Its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md)
exactly when $Y$ is [rigid](../properties/rigid.md).

## Proof

If the Euler characteristic vanishes on both sums, regard the
second as $(X\sqcup Y)\sqcup Y$. Then
[cancellation](sum-euler-characteristic-zero.md) forces vanishing
on $Y$, a contradiction.

Interchanging the copies gives a fixed-point-free homeomorphism.
If $Y$ has a nonidentity homeomorphism, applying it to the first
copy alone gives a homeomorphism which does not commute with
the interchange. Conversely, a
[sum of two rigid spaces](sum-rigid-abelian.md) has abelian
homeomorphism group. $\blacksquare$

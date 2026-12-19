---
name: Functional shrinkings and the Reznichenko property of real function spaces
kind: general
concerns:
  properties: [reznichenko]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.groupable_of_functional_shrinking
---
## Statement

Suppose $C_p(X)$ has the [Reznichenko property](../properties/reznichenko.md).
Let $\mathcal U$ be an open $\omega$-cover of $X$. Suppose each
$U\in\mathcal U$ has an assigned continuous real function $g_U$
equal to $1$ off $U$, and every finite subset of $X$ lies in the
zero set of one of these functions. Then $\mathcal U$ contains a
[groupable ω-subcover](../properties/omega-choose-groupable.md).

## Proof

Apply the [assigned function criterion](pointwise-reznichenko-assigned-functions.md)
with target $\mathbb R$ and $a=0$, $b=1$. $\blacksquare$

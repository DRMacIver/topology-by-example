---
name: The Reznichenko property forces grouping for clopen ω-covers
kind: general
concerns:
  properties: [reznichenko, t1]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.clopen_groupable_of_reznichenko
---
## Statement

Let $Y$ be a [$T_1$ space](../properties/t1.md) with at least two
points. If $C_p(X,Y)$ has the [Reznichenko property](../properties/reznichenko.md),
then every clopen $\omega$-cover of $X$ contains a
[groupable ω-subcover](../properties/omega-choose-groupable.md).

## Proof

Choose distinct $a,b\in Y$. To a clopen cover member $U$ assign
the continuous function equal to $a$ on $U$ and $b$ elsewhere.
Every finite subset of $X$ lies in one member $U$, so the
[assigned function criterion](pointwise-reznichenko-assigned-functions.md)
applies. $\blacksquare$

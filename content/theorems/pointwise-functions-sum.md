---
name: Pointwise convergence on a disjoint sum
kind: general
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.sumHomeomorph
concerns:
  operators: [sum, product, pointwise-function-space]
---
## Statement

For spaces $X,Y,Z$, restriction to the summands gives a homeomorphism
$$
 C_p(X\sqcup Y,Z)\ \cong\ C_p(X,Z)\times C_p(Y,Z).
$$

## Proof

A function on a [disjoint sum](../operators/sum.md) is continuous exactly
when its restrictions to both summands are continuous. Thus the two
restrictions determine the function, and every pair of continuous functions
occurs. Each coordinate evaluation on either side of the correspondence is
a coordinate evaluation on the other, so the correspondence respects the
[topology of pointwise convergence](../operators/pointwise-function-space.md)
in both directions. $\blacksquare$

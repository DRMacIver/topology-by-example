---
name: Continuous maps into a product with pointwise convergence
kind: general
concerns:
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.piTargetHomeomorph
---
## Statement

For any family $(Y_i)_{i\in I}$ the coordinate map is a homeomorphism
of [pointwise function spaces](../operators/pointwise-function-space.md)
$$
 C_p\left(X,\prod_{i\in I}Y_i\right)
 \longrightarrow \prod_{i\in I} C_p(X,Y_i),
 \qquad f\longmapsto (\pi_i\circ f)_{i\in I}.
$$

## Proof

A function into a product is continuous exactly when its coordinates
are continuous, giving the inverse $(g_i)\mapsto(x\mapsto(g_i(x))_i)$.
In both directions continuity can be tested by evaluation at $x\in X$
and projection to $i\in I$. These tests agree. $\blacksquare$

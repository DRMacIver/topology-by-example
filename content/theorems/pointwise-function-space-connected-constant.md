---
name: Evaluation on connected domains with totally disconnected targets
kind: general
concerns:
  properties: [connected, totally-disconnected]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.isHomeomorph_eval
---
## Statement

Let $X$ be [connected](../properties/connected.md), $x\in X$, and
$Y$ [totally disconnected](../properties/totally-disconnected.md).
Evaluation $f\mapsto f(x)$ is a homeomorphism from the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ onto $Y$.

## Proof

The image of a continuous $f\colon X\to Y$ is connected and nonempty,
so it is a singleton. Thus evaluation has as its inverse the map
sending $y$ to the constant function with value $y$. Evaluation is
continuous by the pointwise topology. The inverse is continuous since
each of its coordinates is the identity on $Y$. $\blacksquare$

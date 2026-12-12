---
name: The pointwise function space with a Urysohn target is Urysohn
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg2.urysohn, result.urysohn]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.t25Space
---
## Statement

If $Y$ is [Urysohn](../properties/urysohn.md), then the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is Urysohn.

## Proof

For distinct maps $f,g$ choose $x$ with $f(x) \ne g(x)$.
Choose disjoint closed neighbourhoods of $f(x)$ and $g(x)$ in $Y$.
Their inverse images under evaluation at $x$ are disjoint closed
neighbourhoods of $f$ and $g$. $\blacksquare$

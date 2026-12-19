---
name: Zero-dimensional targets and pointwise convergence
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg2.zero-dimensional, result.zero-dimensional]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.zeroDimensional
---
## Statement

For any space $X$ and any [zero-dimensional](../properties/zero-dimensional.md)
space $Y$, the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is zero-dimensional.

## Proof

At a function $f$, a basic open neighbourhood prescribes open
neighbourhoods of $f(x)$ at finitely many points $x$. Shrink each
of these sets to a clopen neighbourhood of the corresponding value.
The resulting neighbourhood of $f$ is clopen since it is a finite
intersection of inverse images of clopen sets by continuous evaluation
maps. $\blacksquare$

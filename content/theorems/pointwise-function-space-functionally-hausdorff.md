---
name: The pointwise function space with a functionally Hausdorff target is functionally Hausdorff
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg2.functionally-hausdorff, result.functionally-hausdorff]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.functionallyHausdorffSpace
---
## Statement

If $Y$ is [functionally Hausdorff](../properties/functionally-hausdorff.md), then the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is functionally Hausdorff.

## Proof

For distinct maps $f,g$ choose $x$ with $f(x) \ne g(x)$.
Choose a continuous function from $Y$ to the unit interval taking $f(x)$
to zero and $g(x)$ to one. Its composite with evaluation at $x$ is
continuous and separates $f$ and $g$. $\blacksquare$

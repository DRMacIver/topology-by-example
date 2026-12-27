---
name: Evaluation and functional countability
kind: transfer
operator: pointwise-function-space
clauses:
  - [~result.functionally-countable, arg2.functionally-countable]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.FunctionallyCountable.target
---
## Statement

Let $X$ be nonempty. If the [function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [functionally countable](../properties/functionally-countable.md), then so is $Y$.

## Proof

Evaluation at any fixed point of $X$ is continuous in the topology
of pointwise convergence and is onto by the constant functions.
Apply [preservation under continuous images](functionally-countable-continuous-images.md). $\blacksquare$

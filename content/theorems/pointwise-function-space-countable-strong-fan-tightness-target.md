---
name: Constant functions reflect countable strong fan tightness to the target
kind: transfer
operator: pointwise-function-space
conditions: [arg1.nonempty]
clauses:
  - [~result.countable-strong-fan-tightness, arg2.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.FanTightness.target
---
## Statement

Suppose $X$ is nonempty. If the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md),
so does $Y$.

## Proof

The map taking $y$ to the constant function with value $y$ is
continuous in every coordinate. Evaluation at a fixed point of $X$
gives a continuous left inverse. Thus the constant functions form
an embedded copy of $Y$, and the result follows by
[heredity](fan-tightness-hereditary.md). $\blacksquare$

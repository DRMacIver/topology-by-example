---
name: Uncountable powers of nontrivial T₁ spaces lack countable tightness
kind: general
concerns:
  properties: [t1, countable-tightness]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.not_countablyTight_power
---
## Statement

If $I$ is uncountable and $X$ is a [$T_1$ space](../properties/t1.md)
with at least two points, $X^I$ does not have
[countable tightness](../properties/countable-tightness.md).

## Proof

Give $I$ the discrete topology. Then every map from $I$ to $X$ is
continuous and the topology of pointwise convergence is precisely
the product topology. Apply the
[uncountable discrete domain theorem](pointwise-function-space-discrete-tightness.md). $\blacksquare$

---
name: Countable powers of sequential Boolean function spaces
kind: general
concerns:
  properties: [sequential, frechet-urysohn]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.strict_bool_power
---
## Statement

Give $2=\{0,1\}$ the discrete topology. For every $X$, if
$C_p(X,2)$ is [sequential](../properties/sequential.md), each of its
countable powers is [strictly Fréchet–Urysohn](strict-frechet-induced.md).
In particular the countable power is sequential.

## Proof

Apply the [product selection theorem](pointwise-strict-products.md)
with all targets equal to $2$. The singletons form a clopen base and
their cover, repeated, is a development. $\blacksquare$

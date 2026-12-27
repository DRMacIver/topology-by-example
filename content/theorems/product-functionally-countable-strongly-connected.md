---
name: Functional countability and a strongly connected factor
kind: transfer
operator: product
clauses:
  - [~arg1.functionally-countable, ~arg2.strongly-connected, result.functionally-countable]
exchange: true
lean_proof: >-
  fun h k ↦ letI := k; TopologyByExample.FunctionallyCountable.prod_stronglyConnected h
status: lean
lean: TopologyByExample.FunctionallyCountable.prod_stronglyConnected
---
## Statement

If $X$ is [functionally countable](../properties/functionally-countable.md) and $Y$ is
[strongly connected](../properties/strongly-connected.md),
then $X\times Y$ is functionally countable.
The same holds with the factors exchanged.

## Proof

If $Y$ is empty the product is empty. Otherwise fix $y\in Y$.
For continuous $f\colon X\times Y\to\mathbb R$ each section $f(x,\cdot)$
is constant. Thus $f$ has the same range as $x\mapsto f(x,y)$,
which is countable. $\blacksquare$

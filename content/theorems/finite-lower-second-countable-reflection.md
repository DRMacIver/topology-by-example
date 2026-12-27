---
name: "Second countability on the singletons"
kind: transfer
operator: finite-lower
clauses:
  - [~result.second-countable, arg1.second-countable]
status: lean
lean: TopologyByExample.FiniteLower.reflect_secondCountable
lean_proof: "fun _ ↦ TopologyByExample.FiniteLower.reflect_secondCountable"
---
## Statement

If the [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of $X$ is [second countable](../properties/second-countable.md), then so is $X$.

## Proof

Restrict a countable base to the [copy of $X$ formed by the singletons](finite-lower-frechet-urysohn.md).
The [converse](finite-lower-second-countable.md) also holds. $\blacksquare$

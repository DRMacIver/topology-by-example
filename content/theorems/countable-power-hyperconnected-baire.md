---
name: Countable powers of hyperconnected Baire spaces are Baire
kind: transfer
operator: countable-power
clauses:
  - [~arg1.hyperconnected, ~arg1.baire, result.baire]
status: lean
lean: TopologyByExample.HyperconnectedBaire.countablePower
lean_proof: "fun _ _ ↦ TopologyByExample.HyperconnectedBaire.countablePower"
---
## Statement

The [countable power](../operators/countable-power.md) of a [hyperconnected](../properties/hyperconnected.md) [Baire space](../properties/baire.md) is Baire.

## Proof

Apply the [arbitrary product theorem](hyperconnected-baire-arbitrary-products.md) to the constant family indexed by $\mathbb N$. $\blacksquare$

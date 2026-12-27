---
name: Complete Baireness passes from the power to the base
kind: transfer
operator: countable-power
clauses:
  - [~result.completely-baire, arg1.completely-baire]
lean_proof: >-
  fun h ↦ TopologyByExample.CompletelyBaire.of_power h
status: lean
lean: TopologyByExample.CompletelyBaire.of_power
---
## Statement

If the [countable power](../operators/countable-power.md) of $X$ is [completely Baire](../properties/completely-baire.md),
then so is $X$.

## Proof

Evaluation at zero is an [open continuous surjection](completely-baire-open-images.md). $\blacksquare$

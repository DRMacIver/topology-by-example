---
name: "Existence of a countable $k$-network is local on countable powers"
kind: transfer
operator: countable-power
clauses:
  - [~result.locally-countable-k-network, result.countable-k-network]
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.power
---
## Statement

If a [countable power](../operators/countable-power.md) [locally has a countable $k$-network](../properties/locally-countable-k-network.md),
then it [has a countable $k$-network](../properties/countable-k-network.md).

## Proof

If the power is empty, the conclusion holds. Otherwise choose a point
and a neighbourhood as in the hypothesis. The power
[embeds in this neighbourhood](countable-power-neighbourhood-retract.md).
Trace the countable $k$-network on the embedded copy. A compact
subset of the copy is still compact in the neighbourhood. Given a
relative open set containing it, extend the open set to the neighbourhood,
take a finite cover inside this extension and restrict back to the copy. $\blacksquare$

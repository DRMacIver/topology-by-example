---
name: "Countable $k$-networks on the diagonal"
kind: transfer
operator: countable-power
clauses:
  - [~result.countable-k-network, arg1.countable-k-network]
status: lean
lean: TopologyByExample.CountableKNetwork.of_power
lean_proof: "fun h ↦ TopologyByExample.CountableKNetwork.of_power"
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has a [countable $k$-network](../properties/countable-k-network.md), so does $X$.

## Proof

Restrict the network to the constant sequences. These form a copy of $X$.
Any compact subset of this copy remains compact in the power, so taking
traces of the network members preserves the finite covering condition. $\blacksquare$

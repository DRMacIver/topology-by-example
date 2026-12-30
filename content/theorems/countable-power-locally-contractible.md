---
name: Locally contractible countable powers
kind: transfer
operator: countable-power
clauses:
  - [~arg1.contractible, ~arg1.locally-contractible, result.locally-contractible]
lean_proof: "fun h g ↦ @TopologyByExample.LocalHomotopy.localContractible_power X _ h g"
status: lean
lean: TopologyByExample.LocalHomotopy.localContractible_power
---
## Statement

If $X$ is [contractible](../properties/contractible.md) and
[locally contractible](../properties/locally-contractible.md), its
[countable power](../operators/countable-power.md) is locally contractible.

## Proof

The constant family with value $X$ satisfies the
[product criterion](locally-contractible-products.md) with no exceptional
factors. In particular this applies to the
[Hilbert cube](../spaces/hilbert-cube/index.md), since the unit interval
is [contractible](../spaces/unit-interval/contractible.md) and a
[CW complex](../spaces/unit-interval/cw-complex.md). Every CW complex
[is locally contractible](cw-complex-implies-locally-contractible.md). $\blacksquare$

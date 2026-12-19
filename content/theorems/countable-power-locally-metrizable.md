---
name: Local metrizability of a countable power forces metrizability of the factor
kind: transfer
operator: countable-power
clauses:
  - [~result.locally-metrizable, arg1.metrizable]
status: lean
lean: TopologyByExample.metrizable_of_locallyMetrizable_pi_nat
lean_proof: TopologyByExample.metrizable_of_locallyMetrizable_pi_nat
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
[locally metrizable](../properties/locally-metrizable.md), then $X$ is
[metrizable](../properties/metrizable.md).

## Proof

The empty space is metrizable. Otherwise take a metrizable neighbourhood of
a constant sequence. It contains a basic neighbourhood restricting only finitely
many coordinates. Varying an unrestricted coordinate and keeping all others
fixed embeds $X$ in this metrizable subspace. $\blacksquare$

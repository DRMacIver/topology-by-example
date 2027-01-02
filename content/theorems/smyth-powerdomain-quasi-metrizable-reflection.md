---
name: Quasi-metrizability of a T₀ space from its Smyth powerdomain
kind: transfer
operator: smyth-powerdomain
clauses:
  - [~arg1.t0, ~result.quasi-metrizable, arg1.quasi-metrizable]
status: lean
lean: TopologyByExample.SmythPowerdomain.quasiMetrizable_of_smyth
---
## Statement

If the [Smyth powerdomain](../operators/smyth-powerdomain.md) of a
[T₀](../properties/t0.md) space $X$ is
[quasi-metrizable](../properties/quasi-metrizable.md), then so is $X$.

## Proof

Map $x$ to the saturation of $\{x\}$. This set is compact since every
open set containing $x$ contains the saturation. The preimage of each
open box $\square U$ is exactly $U$. Thus the map induces the topology
of $X$ and, by the T₀ axiom, is injective. Restrict a compatible
quasi-metric on the powerdomain to this copy of $X$. $\blacksquare$

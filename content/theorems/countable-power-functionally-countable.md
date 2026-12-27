---
name: Functional countability of a countable power
kind: transfer
operator: countable-power
clauses:
  - [~arg1.strongly-connected, result.functionally-countable]
  - [~result.functionally-countable, arg1.strongly-connected]
lean_proof: >-
  ⟨TopologyByExample.FunctionallyCountable.power_iff.mpr,
  TopologyByExample.FunctionallyCountable.power_iff.mp⟩
status: lean
lean: TopologyByExample.FunctionallyCountable.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
[functionally countable](../properties/functionally-countable.md) if and only if $X$ is [strongly connected](../properties/strongly-connected.md).

## Proof

If $X$ is strongly connected, so is its
[countable power](countable-power-strongly-connected.md),
which is therefore [functionally countable](strongly-connected-implies-functionally-countable.md).

Conversely, suppose $f\colon X\to\mathbb R$ is continuous and takes two
distinct values $a,b$. Then the map $(x_n)\mapsto(f(x_n))_n$ is continuous
into $\mathbb R^{\mathbb N}$ and its image contains $\{a,b\}^{\mathbb N}$,
which is uncountable by the diagonal argument. This contradicts
[countability of metrizable images](functionally-countable-metrizable-images.md). $\blacksquare$

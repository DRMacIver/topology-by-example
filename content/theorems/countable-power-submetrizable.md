---
name: Submetrizability and countable powers
kind: transfer
operator: countable-power
rule: iff-all
property: submetrizable
status: lean
lean: TopologyByExample.Factors.Power.submetrizable_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [submetrizable](../properties/submetrizable.md) if and only if $X$ is submetrizable.

## Proof

Use the [embedding by constant sequences](countable-power-diagonal-embedding.md) to identify $X$ with a subspace of $X^{\mathbb N}$. A coarser metrizable topology restricts to a coarser metrizable topology on every subspace. Conversely, take the countable product of the coarser metrizable topology on $X$. This is metrizable, and every basic open cylinder for it is open in the original product topology. $\blacksquare$

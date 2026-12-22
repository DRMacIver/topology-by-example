---
name: Weakly Lindelöf core-compact spaces with a σ-locally finite network are separable
kind: implication
hypotheses: [weakly-lindelof, core-compact, sigma-locally-finite-network]
conclusion: separable
status: lean
lean: TopologyByExample.separable_of_weaklyLindelof_coreCompact_network
---
## Statement

A [weakly Lindelöf](../properties/weakly-lindelof.md)
[core-compact](../properties/core-compact.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [separable](../properties/separable.md).

## Proof

Cover the space by
[separable open neighbourhoods](core-compact-sigma-locally-finite-network-implies-countable-tightness.md).
Choose a countable subfamily with dense union and take a countable dense
subset of each chosen neighbourhood. Their union is countable, and its
closure contains every chosen neighbourhood, so it is dense. $\blacksquare$

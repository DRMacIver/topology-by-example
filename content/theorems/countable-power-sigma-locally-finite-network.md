---
name: 'σ-locally finite networks in countable powers'
kind: transfer
operator: countable-power
rule: iff-all
property: sigma-locally-finite-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
if and only if $X$ does.

## Proof

A σ-locally finite network on $X$ gives one on its power by the
[countable product theorem](countable-product-sigma-locally-finite-networks.md).
Conversely, the constant sequences form a copy of $X$. Taking traces
of a network on this copy gives a network there and preserves the
local finiteness of each family. $\blacksquare$

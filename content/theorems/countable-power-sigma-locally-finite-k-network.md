---
name: 'σ-locally finite $k$-networks in countable powers'
kind: transfer
operator: countable-power
rule: iff-all
property: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
if and only if $X$ does.

## Proof

A σ-locally finite $k$-network on $X$ gives one on its power by the
[countable product theorem](countable-product-sigma-locally-finite-k-networks.md).

Conversely, take traces on the copy of $X$ formed by the constant
sequences. Each locally finite family remains locally finite there.
For a compact subset of the copy inside a relatively open set,
extend that open set to the power. The compact subset is still
compact in the power, so a finite family of network members covers
it inside the extension. Their traces give the required finite
cover in the copy. $\blacksquare$

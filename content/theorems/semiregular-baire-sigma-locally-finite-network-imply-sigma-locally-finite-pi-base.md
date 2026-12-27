---
name: 'A σ-locally finite network in a semiregular Baire space gives a σ-locally finite $\pi$-base'
kind: implication
hypotheses: [baire, sigma-locally-finite-network, semiregular]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.of_semiregular
---
## Statement

A [semiregular](../properties/semiregular.md)
[Baire space](../properties/baire.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Every nonempty open set contains a nonempty regular open set
since the regular open sets form a base. Apply the
[construction using interiors of network closures](baire-sigma-locally-finite-network-regular-opens-pi-base.md). $\blacksquare$

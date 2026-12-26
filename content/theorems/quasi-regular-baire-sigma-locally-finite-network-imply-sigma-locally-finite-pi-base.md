---
name: 'A σ-locally finite network in a quasi-regular Baire space gives a σ-locally finite $\pi$-base'
kind: implication
hypotheses: [baire, sigma-locally-finite-network, quasi-regular]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.of_quasiRegular
---
## Statement

A [quasi-regular](../properties/quasi-regular.md)
[Baire space](../properties/baire.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Given a nonempty open $U$, choose a nonempty open $V$ with
$\overline V\subseteq U$. Then $\operatorname{int}\overline V$
is a nonempty regular open subset of $U$. Apply the
[construction using interiors of network closures](baire-sigma-locally-finite-network-regular-opens-pi-base.md). $\blacksquare$

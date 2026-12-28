---
name: Almost P-spaces with σ-locally countable bases have σ-locally finite networks
kind: implication
hypotheses: [sigma-locally-countable-base, almost-p-space]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.network_of_almostP
---
## Statement

Every [almost P-space](../properties/almost-p-space.md) with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

Choose a [base and a cover](almost-p-locally-finite-cover.md)
such that the cover is a countable union of locally finite families
and each cover member meets only countably many basic sets.
The [criterion for σ-locally finite networks](locally-finite-covers-sigma-locally-finite-network.md)
applies. $\blacksquare$

---
name: Nodec spaces with σ-locally countable bases have σ-locally finite networks
kind: implication
hypotheses: [sigma-locally-countable-base, nodec]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.network_of_nodec
---
## Statement

Every [nodec space](../properties/nodec.md) with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

Choose a [base and a cover](nodec-locally-finite-cover.md)
such that the cover is a countable union of locally finite families
and each cover member meets only countably many basic sets.
The [criterion for σ-locally finite networks](locally-finite-covers-sigma-locally-finite-network.md)
applies. $\blacksquare$

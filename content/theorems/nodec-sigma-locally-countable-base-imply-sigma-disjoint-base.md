---
name: Nodec spaces with σ-locally countable bases have σ-disjoint bases
kind: implication
hypotheses: [sigma-locally-countable-base, nodec]
conclusion: sigma-disjoint-base
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.disjoint_of_nodec
---
## Statement

Every [nodec space](../properties/nodec.md) with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
has a [σ-disjoint base](../properties/sigma-disjoint-base.md).

## Proof

Choose a [base and a cover](nodec-locally-finite-cover.md)
such that the cover is a countable union of locally finite families
and each cover member meets only countably many basic sets.
The [criterion for σ-disjoint bases](locally-finite-covers-sigma-disjoint-base.md)
applies. $\blacksquare$

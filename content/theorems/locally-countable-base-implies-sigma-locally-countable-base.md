---
name: 'One locally countable family suffices'
kind: implication
hypotheses: [locally-countable-base]
conclusion: sigma-locally-countable-base
status: lean
lean: TopologyByExample.HasLocallyCountableBase.sigmaLocallyCountable
---
## Statement

A [locally countable base](../properties/locally-countable-base.md)
is [σ-locally countable](../properties/sigma-locally-countable-base.md).

## Proof

Use the entire base as the first family and take empty families
thereafter. $\blacksquare$

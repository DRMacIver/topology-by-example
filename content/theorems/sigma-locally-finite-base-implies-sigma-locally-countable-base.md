---
name: 'Local finiteness gives local countability in each family'
kind: implication
hypotheses: [sigma-locally-finite-base]
conclusion: sigma-locally-countable-base
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.of_sigmaLocallyFinite
---
## Statement

A [σ-locally finite base](../properties/sigma-locally-finite-base.md)
is [σ-locally countable](../properties/sigma-locally-countable-base.md).

## Proof

The same neighbourhoods work, since every finite family is countable. $\blacksquare$

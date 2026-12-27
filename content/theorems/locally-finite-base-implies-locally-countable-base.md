---
name: 'Local finiteness gives local countability'
kind: implication
hypotheses: [locally-finite-base]
conclusion: locally-countable-base
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.locallyCountable
---
## Statement

A [locally finite base](../properties/locally-finite-base.md)
is [locally countable](../properties/locally-countable-base.md).

## Proof

A neighbourhood meeting only finitely many basic open sets meets
at most countably many of them. $\blacksquare$

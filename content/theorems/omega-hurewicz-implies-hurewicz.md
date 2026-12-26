---
name: The first power is Hurewicz
kind: implication
hypotheses: [omega-hurewicz]
conclusion: hurewicz
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.hurewicz
---
## Statement

Every space that is [Hurewicz in all finite powers](../properties/omega-hurewicz.md)
is [Hurewicz](../properties/hurewicz.md).

## Proof

The first power maps continuously onto the space by evaluation at its only coordinate.
Apply [preservation by continuous images](hurewicz-continuous-images.md). $\blacksquare$

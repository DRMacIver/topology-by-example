---
name: Alster spaces have Hurewicz finite powers
kind: implication
hypotheses: [alster]
conclusion: omega-hurewicz
status: lean
lean: TopologyByExample.Alster.omegaHurewicz
---
## Statement

Every [Alster](../properties/alster.md) space is
[Hurewicz in all finite powers](../properties/omega-hurewicz.md).

## Proof

The [product with a singleton](product-alster-hurewicz.md)
shows that an Alster space is Hurewicz. Its finite powers are
[Alster](product-alster.md), so they too are Hurewicz. $\blacksquare$

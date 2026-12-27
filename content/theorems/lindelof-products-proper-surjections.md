---
name: Proper surjections and Lindelöf products
kind: general
concerns: {properties: [alster, productively-lindelof, powerfully-lindelof, lindelof-square]}
status: lean
lean: TopologyByExample.LindelofProductAgreement.of_proper
---
## Statement

Let $f:X\to Y$ be a continuous closed surjection with compact fibres.
Then $X$ and $Y$ agree on each of the following four conditions.
They may be [Alster](../properties/alster.md), [productively Lindelöf](../properties/productively-lindelof.md), [powerfully Lindelöf](../properties/powerfully-lindelof.md) or have a [Lindelöf square](../properties/lindelof-square.md).

## Proof

Each condition passes to continuous images and to proper preimages.
For the Alster property use [continuous images](alster-countable-images.md)
and [proper preimages](alster-proper-preimages.md).
For productive Lindelöfness use
[continuous images](productively-lindelof-continuous-images.md)
and [proper preimages](productively-lindelof-proper-preimages.md).
For powerful Lindelöfness use
[continuous images](powerfully-lindelof-continuous-images.md)
and [proper preimages](powerfully-lindelof-proper-preimages.md).
For Lindelöf squares use [continuous images](lindelof-square-continuous-images.md)
and [proper preimages](lindelof-square-proper-preimages.md). $\blacksquare$

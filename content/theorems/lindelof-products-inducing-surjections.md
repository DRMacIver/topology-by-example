---
name: Inducing surjections and Lindelöf products
kind: general
concerns: {properties: [alster, productively-lindelof, powerfully-lindelof, lindelof-square]}
status: lean
lean: TopologyByExample.LindelofProductAgreement.of_inducing
---
## Statement

Suppose $f:X\to Y$ is onto and the open sets of $X$ are exactly the
preimages of open sets of $Y$. Then $X$ and $Y$ agree on each of the following four conditions.
They may be [Alster](../properties/alster.md), [productively Lindelöf](../properties/productively-lindelof.md), [powerfully Lindelöf](../properties/powerfully-lindelof.md) or have a [Lindelöf square](../properties/lindelof-square.md).

## Proof

Such a surjection is [proper](inducing-surjections-proper.md).
Apply the [proper surjection theorem](lindelof-products-proper-surjections.md). $\blacksquare$

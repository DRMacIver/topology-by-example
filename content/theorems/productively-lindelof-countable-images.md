---
name: Countable covers by productively Lindelöf images
kind: general
concerns: {properties: [productively-lindelof]}
status: lean
lean: TopologyByExample.ProductivelyLindelof.of_images
---
## Statement

A space covered by countably many continuous images of
[productively Lindelöf](../properties/productively-lindelof.md) spaces is productively Lindelöf.

## Proof

For every Lindelöf space $Z$ the product of the given space with $Z$
is covered by the products of these images with $Z$. Each product is
Lindelöf by [preservation under continuous images](productively-lindelof-continuous-images.md).
Choosing a countable subcover on each of the countably many pieces suffices. $\blacksquare$

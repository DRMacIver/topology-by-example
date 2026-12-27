---
name: Continuous images of productively Lindelöf spaces
kind: general
concerns: {properties: [productively-lindelof]}
status: lean
lean: TopologyByExample.ProductivelyLindelof.image
---
## Statement

Every continuous image of a [productively Lindelöf](../properties/productively-lindelof.md) space is productively Lindelöf.

## Proof

If $f:X\to Y$ is continuous and onto, so is
$f\times\operatorname{id}_Z:X\times Z\to Y\times Z$ for every
Lindelöf space $Z$. Lindelöfness passes to continuous images. $\blacksquare$

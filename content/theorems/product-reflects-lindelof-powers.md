---
name: Covering properties of product factors
kind: transfer
operator: product
clauses:
  - [~result.alster, arg1.alster]
  - [~result.productively-lindelof, arg1.productively-lindelof]
  - [~result.powerfully-lindelof, arg1.powerfully-lindelof]
  - [~result.lindelof-square, arg1.lindelof-square]
exchange: true
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.Alster.image h continuous_fst Prod.fst_surjective,
  fun h ↦ TopologyByExample.ProductivelyLindelof.image h continuous_fst Prod.fst_surjective,
  fun h ↦ TopologyByExample.PowerfullyLindelof.image h continuous_fst Prod.fst_surjective,
  fun h ↦ TopologyByExample.LindelofSquare.image h continuous_fst Prod.fst_surjective⟩
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.ProductivelyLindelof.image
---
## Statement

If $Y$ is nonempty, each of the following conditions on the
[product](../operators/product.md) $X\times Y$ passes to $X$.
The product may be [Alster](../properties/alster.md), [productively Lindelöf](../properties/productively-lindelof.md), [powerfully Lindelöf](../properties/powerfully-lindelof.md) or have a [Lindelöf square](../properties/lindelof-square.md).
The same holds with the factors exchanged.

## Proof

The projection is a continuous surjection. Apply preservation under
continuous images for the [Alster property](alster-countable-images.md),
[productive Lindelöfness](productively-lindelof-continuous-images.md),
[powerful Lindelöfness](powerfully-lindelof-continuous-images.md)
and [Lindelöfness of the square](lindelof-square-continuous-images.md). $\blacksquare$

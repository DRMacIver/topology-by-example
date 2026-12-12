---
name: The hereditary Lindelöf property reflected by products
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~result.hereditarily-lindelof
  - arg1.hereditarily-lindelof
- - ~result.hereditarily-lindelof
  - arg2.hereditarily-lindelof
status: lean
lean: TopologyByExample.Factors.Product.lindelof
lean_proof: ⟨fun _ ↦ (TopologyByExample.Factors.Product.lindelof (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.lindelof
  (X := X) (Y := Y)).2⟩
---
## Statement

Suppose $X$ and $Y$ are nonempty. If the [product](../operators/product.md) $X\times Y$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md), then both $X$ and $Y$ are hereditarily Lindelöf.

## Proof

Fix one coordinate to embed the other factor as a subspace. Every subspace of this copy is a subspace of the ambient space, so the hereditary property passes to the copy. $\blacksquare$

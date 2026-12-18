---
name: Coherence of a product of a Hausdorff space and a coherent Alexandrov space
kind: transfer
operator: product
clauses:
  - [~arg1.t2, ~arg2.alexandrov, ~arg2.coherent, result.coherent]
  - [~arg1.alexandrov, ~arg1.coherent, ~arg2.t2, result.coherent]
status: lean
lean: TopologyByExample.coherentSpace_prod_of_t2_alexandrov
lean_proof: >-
  ⟨fun ht ha hc ↦ @TopologyByExample.coherentSpace_prod_of_t2_alexandrov X Y _ _ ht ha hc,
  fun ha hc ht ↦ @TopologyByExample.coherentSpace_prod_of_alexandrov_t2 X Y _ _ ha hc ht⟩
---
## Statement

The [product](../operators/product.md) of a [Hausdorff](../properties/t2.md)
space and a [coherent](../properties/coherent.md)
[Alexandrov](../properties/alexandrov.md) space is coherent.

## Proof

In the Hausdorff factor every ultrafilter has at most one limit.
Thus whenever it has two limits, they coincide and this same point
lies in every neighbourhood of both. The
[ultrafilter criterion for coherence of products](product-coherent-directed-limits.md)
applies. Interchanging the factors gives the other order. $\blacksquare$

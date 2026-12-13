---
name: Coherent row fan times the one-point compactification of the naturals
construction:
  operator: product
  args: [coherent-fan, opc-discrete-naturals]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨(TopologyByExample.CoherentFan.q, OnePoint.infty)⟩"}
lean:
  type: "TopologyByExample.CoherentFan × OnePoint ℕ"
  module: TopologyByExample.Operators.CoreProductTransfers
forms:
  subject: the product of the coherent row fan and the one-point compactification of the naturals
---
## Definition

The [product](../../operators/product.md) of the [coherent row fan](../coherent-fan/index.md) and the [one-point compactification of the discrete natural numbers](../opc-discrete-naturals/index.md).

## Description

Both factors are coherent, yet their product is [not coherent](coherent.md).

---
name: 'Second category of a quotient fan'
kind: transfer
operator: knaster-quotient
conditions: [arg1.nonempty]
clauses:
  - [~arg1.compact, ~arg1.t2, result.second-category]
status: lean
lean: TopologyByExample.KnasterQuotient.category
lean_proof: "fun _ _ ↦ TopologyByExample.KnasterQuotient.category"
---
## Statement

Over a nonempty compact Hausdorff space the [Knaster–Kuratowski quotient fan](../operators/knaster-quotient.md) is of second category.

## Proof

The punctured fan is a nonempty open subspace of the
[Baire fan](../spaces/knaster-kuratowski-fan/baire.md), hence of second
category. Its [product with the compact base](product-locally-compact-second-category-left.md)
is of second category and is open in the quotient. Meagreness of the
whole space would imply meagreness of this open subspace. $\blacksquare$

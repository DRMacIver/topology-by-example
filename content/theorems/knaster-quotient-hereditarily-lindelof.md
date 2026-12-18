---
name: Hereditarily Lindelöf quotient fans
kind: transfer
operator: knaster-quotient
clauses:
  - [~arg1.hereditarily-lindelof, result.hereditarily-lindelof]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t2, result.normal]
status: lean
lean: TopologyByExample.KnasterQuotient.hereditary
lean_proof: "⟨fun _ ↦ TopologyByExample.KnasterQuotient.hereditary, fun _ _ _ ↦ TopologyByExample.KnasterQuotient.normal_hereditary⟩"
---
## Statement

The [quotient fan](../operators/knaster-quotient.md) over a hereditarily
Lindelöf space is hereditarily Lindelöf. If the space is also regular
Hausdorff, its quotient fan is normal.

## Proof

Let $K$ denote the Knaster–Kuratowski fan. Every subspace of $X\times K$
is Lindelöf. Indeed, refine a cover by open rectangles using a fixed
countable base in the second coordinate. Group the rectangles by their
second coordinates. Within each group countably many first coordinates
cover their union by hereditary Lindelöfness of $X$. Keeping the
corresponding rectangles gives a countable subcover.

Hereditary Lindelöfness passes to continuous images, by restricting
the map to the preimage of each subspace. In the regular Hausdorff case
the product is regular Hausdorff and Lindelöf, hence normal. Normality
passes to the quotient since the quotient map is closed. $\blacksquare$

---
name: A product with a discrete second factor preserves para-Lindelöf spaces
kind: transfer
operator: product
clauses:
  - [~arg1.para-lindelof, ~arg2.discrete, result.para-lindelof]
exchange: true
status: lean
lean: TopologyByExample.para_prod
lean_proof: "fun h h' ↦ by let := h; let := h'; exact TopologyByExample.para_prod"
---
## Statement

If $D$ is discrete and $X$ is para-Lindelöf, then $X \times D$ is para-Lindelöf.

The same holds with the two factors exchanged.

## Proof

Restrict an open cover to each open copy of $X$ indexed by a point of $D$. Choose a locally countable open refinement there. Combining these refinements gives the required cover since each point has a neighbourhood inside its own copy and this neighbourhood misses every other copy.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$

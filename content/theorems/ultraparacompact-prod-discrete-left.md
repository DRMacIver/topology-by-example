---
name: A product with a discrete first factor preserves ultraparacompact spaces
kind: transfer
operator: product
clauses:
  - [~arg1.discrete, ~arg2.ultraparacompact, result.ultraparacompact]
status: lean
lean: TopologyByExample.ultra_prod_left
lean_proof: "fun h h' ↦ by let := h; let := h'; exact TopologyByExample.ultra_prod_left"
---
## Statement

If $D$ is discrete and $X$ is ultraparacompact, then $D \times X$ is ultraparacompact.

## Proof

Restrict an open cover to each open copy of $X$ indexed by a point of $D$. Choose a pairwise disjoint open refinement there. Combining these refinements gives the required cover since distinct copies are disjoint. $\blacksquare$

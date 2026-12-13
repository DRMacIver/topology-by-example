---
name: A product with a discrete second factor preserves ultraparacompact spaces
kind: transfer
operator: product
clauses:
  - [~arg1.ultraparacompact, ~arg2.discrete, result.ultraparacompact]
status: lean
lean: TopologyByExample.ultra_prod
lean_proof: "fun h h' ↦ by let := h; let := h'; exact TopologyByExample.ultra_prod"
---
## Statement

If $D$ is discrete and $X$ is ultraparacompact, then $X \times D$ is ultraparacompact.

## Proof

Restrict an open cover to each open copy of $X$ indexed by a point of $D$. Choose a pairwise disjoint open refinement there. Combining these refinements gives the required cover since distinct copies are disjoint. $\blacksquare$

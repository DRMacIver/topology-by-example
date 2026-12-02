---
name: First countability of a lexicographic cone passes to its original space
kind: transfer
operator: pathless-cone
clauses:
  - [~result.first-countable, arg1.first-countable]
lean: TopologyByExample.PathlessCone.firstCountableTopology_of
lean_proof: fun h ↦ by let := h; exact TopologyByExample.PathlessCone.firstCountableTopology_of
status: lean
---
## Statement

If the uniform cone with lexicographic height over $X$ is first countable, then
$X$ is first countable.

## Proof

The top-height copy of $X$ is a subspace of the cone, and first countability
passes to subspaces. $\blacksquare$

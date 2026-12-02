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

The set $X\times\{1_K\}$ is a subspace of the cone, and it is homeomorphic to
$X$ because the cylinder is an open subspace of the cone carrying the product
topology. First countability
passes to subspaces. $\blacksquare$

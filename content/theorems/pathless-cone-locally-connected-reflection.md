---
name: Local connectedness of a lexicographic cone passes to its original space
kind: transfer
operator: pathless-cone
clauses:
  - [~result.locally-connected, arg1.locally-connected]
lean: TopologyByExample.PathlessCone.locallyConnectedSpace_of
lean_proof: fun h ↦ by let := h; exact TopologyByExample.PathlessCone.locallyConnectedSpace_of
status: lean
---
## Statement

If the uniform cone with lexicographic height over $X$ is locally connected,
then $X$ is locally connected.

## Proof

The positive cylinder is open in the cone, so it is locally connected. Its
projection onto $X$ is continuous, open and surjective. Images of connected
open neighbourhoods therefore give connected open neighbourhoods in $X$.
$\blacksquare$

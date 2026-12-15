---
name: Countable tightness of a uniform-height cone passes to the base
kind: transfer
operator: uniform-cone
clauses:
  - [~result.countable-tightness, arg1.countable-tightness]
status: lean
lean: TopologyByExample.SatV3.countablyTightSpace_of_uniformCone
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.SatV3.countablyTightSpace_of_uniformCone"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ has [countable tightness](../properties/countable-tightness.md), then so does $X$.

## Proof

The copy $X \times \{1\}$ at height one is a subspace of $C_u(X)$ homeomorphic to $X$, and countable tightness passes to subspaces: if $x$ lies in the closure of $S \subseteq X$ then it lies in the closure of the image of $S$ in the cone, hence in the closure of a countable subset of that image, and the preimage of this countable set is a countable subset of $S$ whose closure in $X$ contains $x$. $\blacksquare$

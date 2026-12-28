---
name: Cofinite refinement of hyperconnected ω-resolvable spaces
kind: transfer
operator: cofinite-refinement
clauses:
  - [~arg1.hyperconnected, ~arg1.omega-resolvable, result.hyperconnected]
status: lean
lean: TopologyByExample.CofiniteRefinement.hyperconnected
lean_proof: "fun h ↦ @TopologyByExample.CofiniteRefinement.hyperconnected _ _ h"
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) of a
[hyperconnected](../properties/hyperconnected.md)
[ω-resolvable](../properties/omega-resolvable.md) space
is hyperconnected.

## Proof

Two nonempty open sets meet in a nonempty open set, which is
[infinite](omega-resolvable-infinite-open.md). Thus after deleting
finitely many points from each, they still meet. This proves the
claim for basic open sets and hence for all open sets. $\blacksquare$

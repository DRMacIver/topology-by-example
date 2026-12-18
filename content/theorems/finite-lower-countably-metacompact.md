---
name: Finite lower Vietoris hyperspaces preserve countable metacompactness
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.countably-metacompact, result.countably-metacompact]
status: lean
lean: TopologyByExample.FiniteLower.countablyMetacompact
lean_proof: 'fun h ↦ @TopologyByExample.FiniteLower.countablyMetacompact X _ h'
---
## Statement

The [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of a [countably metacompact](../properties/countably-metacompact.md)
space is countably metacompact.

## Proof

For a countable open cover, the pullback to $X$ along the singleton
map is still countable. Countable metacompactness supplies a point-finite
open refinement there. Taking the hit sets of that refinement gives a
point-finite open refinement of the original cover by the
[metacompactness argument](finite-lower-metacompact.md). $\blacksquare$

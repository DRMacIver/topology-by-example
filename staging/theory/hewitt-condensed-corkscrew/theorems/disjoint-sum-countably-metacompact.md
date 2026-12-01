---
name: Disjoint sums of countably metacompact spaces
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_sigma
concerns: {properties: [countably-metacompact]}
---
## Statement

The topological disjoint sum of any family of countably metacompact spaces
is countably metacompact.

## Proof

Restrict a countable open cover to each summand and take a point-finite
open refinement there. The summands are open, so the union of their
refinements is open in the sum. It refines the given cover, and any
point occurs only in the refinement from its own summand.
$\blacksquare$

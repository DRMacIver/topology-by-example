---
name: 'Point-finite refinements from a base'
kind: implication
hypotheses: [point-finite-base]
conclusion: metacompact
status: lean
lean: TopologyByExample.HasPointFiniteBase.metacompact
---
## Statement

Every space with a [point-finite base](../properties/point-finite-base.md)
is [metacompact](../properties/metacompact.md).

## Proof

Given an open cover, retain all basic open sets contained in some
member of the cover. These still cover, and the resulting open
refinement is point-finite as a subfamily of the base. $\blacksquare$

---
name: Invariance of the two endpoint fibres together
status: lean
lean: TopologyByExample.ProjectiveTree.endpoint_invariant
order: 90
---
## Statement

Every homeomorphism preserves $q^{-1}(\{0,1\})$ setwise.

## Proof

The endpoints of the interval are exactly the points whose
deletion leaves it connected. Thus every interval homeomorphism
permutes them. The [invariant-set argument](../../../theorems/souslin-marker-open-orbits.md)
lifts this property to the tree, applied in both directions. $\blacksquare$

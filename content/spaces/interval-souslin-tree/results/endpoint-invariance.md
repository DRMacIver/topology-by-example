---
name: Homeomorphisms preserve the union of the endpoint fibres
status: lean
lean: TopologyByExample.ProjectiveTree.endpoint_invariant
order: 90
---
## Statement

Every homeomorphism of the space onto itself maps $q^{-1}(\{0,1\})$
onto itself.

## Proof

The endpoints of the interval are exactly the points whose
deletion leaves it connected. Thus every interval homeomorphism
permutes them. The set $\{0,1\}$ is closed, so the first two paragraphs
of the [proof for invariant sets of
colours](../../../theorems/souslin-marker-open-orbits.md) show that every
homeomorphism of the space maps $q^{-1}(\{0,1\})$ into itself. Apply
this to the inverse as well. $\blacksquare$

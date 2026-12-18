---
name: Spaces with a focal point are ultraparacompact
kind: implication
hypotheses: [has-focal-point]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.HasFocalPoint.ultraparacompact
cross_ids:
  pi-base: [T000599]
---
## Statement

Every space with a focal point is ultraparacompact.

## Proof

Every open cover of $X$ has a member containing the focal point, which
must be $X$ itself. The one-set cover $\{X\}$ is a disjoint open refinement. $\blacksquare$

---
name: Open extension of a nonempty separable space is not countable dense homogeneous
kind: transfer
operator: open-extension
conditions:
- arg1.nonempty
clauses:
- - ~arg1.separable
  - ~result.countable-dense-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.openExtension_not_cdh
lean_proof: fun hs h ↦ by let _ := hs; exact TopologyByExample.HomeoGroups.openExtension_not_cdh
  h
---
## Statement

The [open extension](../operators/open-extension.md) of any nonempty [separable](../properties/separable.md) space is not [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

If $D_0$ is countable and dense in $X$, then both $D_0$ and $D_0 \cup \{\infty\}$ are countable dense in the open extension, yet every autohomeomorphism fixes $\infty$. $\blacksquare$

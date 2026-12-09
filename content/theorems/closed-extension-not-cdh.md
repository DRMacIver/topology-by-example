---
name: Closed extension of a nonempty space is not countable dense homogeneous
kind: transfer
operator: closed-extension
conditions:
- arg1.nonempty
clauses:
- - ~result.countable-dense-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.closedExtension_not_cdh
lean_proof: TopologyByExample.HomeoGroups.closedExtension_not_cdh
---
## Statement

The [closed extension](../operators/closed-extension.md) of any nonempty space is not [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

In the closed extension of a nonempty space, both $\{\infty\}$ and $\{\infty, x\}$ are countable dense subsets of different cardinalities, so no autohomeomorphism maps one to the other. $\blacksquare$

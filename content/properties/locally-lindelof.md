---
name: "Locally Lindelöf"
role: secondary
counted: false
lean: TopologyByExample.LocallyLindelofSpace X
lean_invariant: TopologyByExample.LocallyLindelofSpace.invariant
forms:
  adjective: "locally Lindelöf"
  predicate: "is locally Lindelöf"
  negation: "is not locally Lindelöf"
  plural: "are locally Lindelöf"
  plural_negation: "are not locally Lindelöf"
---
## Definition

A space is **locally Lindelöf** if each point has a
[Lindelöf](lindelof.md) neighbourhood with its subspace topology.
The neighbourhood need not be open.

## Motivation

This local covering condition passes to
[closed subspaces](../theorems/closed-subspace-locally-lindelof.md) and
[continuous open images](../theorems/open-image-locally-lindelof.md).
The [disjoint sum](../theorems/sum-locally-lindelof.md) of two locally
Lindelöf spaces is locally Lindelöf.

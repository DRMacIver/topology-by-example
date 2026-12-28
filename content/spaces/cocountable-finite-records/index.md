---
name: Cocountable refinement of the space of finite records
construction:
  operator: cocountable-refinement
  args: [finite-records]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.FiniteRecords.refinement_nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.FiniteRecords.refinement_nontrivial}
lean:
  type: TopologyByExample.CocountableRefinement TopologyByExample.FiniteRecords.Point
  module: TopologyByExample.Spaces.CocountableFiniteRecords
forms:
  subject: the cocountable refinement of the space of finite records
---
## Definition

Take the [space of finite records](../finite-records/index.md) and
give each point $x$ the basic neighbourhoods $B(x,n)\setminus C$
for $n\in\mathbb N$ and countable $C$ missing $x$. This is its
[cocountable refinement](../../operators/cocountable-refinement.md).

## Description

The space has [no isolated points](has-isolated-point.md), so
[superconnectedness](../../theorems/cocountable-refinement-superconnected.md)
survives from the
[original topology](../finite-records/superconnected.md).
The [closed discrete levels](../finite-records/sigma-closed-discrete.md)
still form a
[countable closed discrete cover](../../theorems/cocountable-refinement-sigma-closed-discrete.md).
Every [countable subset is closed](../../theorems/cocountable-refinement-countable-sets-closed.md).

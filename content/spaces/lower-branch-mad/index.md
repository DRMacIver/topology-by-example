---
name: Finite lower Vietoris hyperspace of the Noetherian space with binary branches
construction:
  operator: finite-lower
  args: [branch-mad]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteLower TopologyByExample.BranchMAD.Space
  module: TopologyByExample.Spaces.PrivateFiniteLower
forms:
  subject: the finite lower Vietoris hyperspace of the Noetherian space with binary branches
---
## Definition

Take the [finite lower Vietoris hyperspace](../../operators/finite-lower.md)
of the [Noetherian space with almost disjoint blocks and binary branches](../branch-mad/index.md).
Its points are nonempty finite sets. A basic open set requires them
to meet each of a finite list of prescribed open sets.

## Description

The [singleton embedding](../../theorems/finite-lower-frechet-urysohn.md)
preserves a copy of the [space with binary branches](../branch-mad/index.md).
This subspace [fails to be Fréchet–Urysohn](../branch-mad/frechet-urysohn.md),
so the hyperspace fails too. Yet the hyperspace is
[sequential](../../theorems/finite-lower-sequential.md) since the original
space is countable, locally compact and sequential.

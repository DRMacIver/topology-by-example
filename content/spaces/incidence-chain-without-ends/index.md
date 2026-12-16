---
name: Incidence chain without its ends
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CutChain.Core
  module: TopologyByExample.Spaces.General.Bundle29
forms:
  subject: the incidence chain without its ends
---
## Definition

Take the subspace of the [incidence chain](../incidence-chain/index.md)
consisting of all vertices and leaves, deleting $+\infty$ and $-\infty$.

## Description

The space has a [clopen base](zero-dimensional.md), yet its covering
dimension [is not finite](finite-dimensional.md). The obstruction
comes from the [common leaves](results/forced-intersection.md) of
neighbourhoods of vertices at a single height.

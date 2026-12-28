---
name: Nowhere dense refinement of the fan of fences
construction:
  operator: nowhere-dense-refinement
  args: [fence-fan]
lean:
  type: TopologyByExample.NowhereDenseRefinement TopologyByExample.Spaces.FenceFan.Space
  module: TopologyByExample.Spaces.AlphaFence
forms:
  subject: the nowhere dense refinement of the fan of fences
---
## Definition

Take the [nowhere dense refinement](../../operators/nowhere-dense-refinement.md)
of the [fan of fences](../fence-fan/index.md). The vertices are
isolated and dense, so a set is nowhere dense precisely when it
contains no vertex. This leaves the vertex singletons and the edge
neighbourhoods $S(A,n)$ unchanged as basic neighbourhoods at those
points. At the apex take the apex together with all vertices of
height at least $N$, for $N\in\mathbb N$.

## Description

The original fan is [weakly σ-discrete](../fence-fan/weakly-sigma-discrete.md)
and has a [σ-discrete base](../fence-fan/sigma-discrete-base.md).
Its [refinement still has such a base](../../theorems/nowhere-dense-refinement-bases.md).
The edge points now form a closed discrete set, and open sets
covering them obstruct [para-Lindelöfness](para-lindelof.md) at the apex.

---
name: Cut-point spaces retain their cuts in the α-topology
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~arg1.cut-point-space, result.cut-point-space]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.cutPointSpace
lean_proof: fun _ ↦ TopologyByExample.NowhereDenseRefinement.cutPointSpace
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
of a [cut-point space](../properties/cut-point-space.md)
is a cut-point space.

## Proof

The refinement is still [connected](nowhere-dense-refinement-connected.md).
After any point is removed, a separation in the original topology
is still a separation in the finer topology. $\blacksquare$

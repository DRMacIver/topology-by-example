---
name: Submetrizability in the α-topology
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~arg1.submetrizable, result.submetrizable]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.submetrizable
lean_proof: fun _ ↦ TopologyByExample.NowhereDenseRefinement.submetrizable
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
of a [submetrizable](../properties/submetrizable.md) space is
submetrizable.

## Proof

A metrizable topology coarser than the original topology is also
coarser than the refinement. $\blacksquare$

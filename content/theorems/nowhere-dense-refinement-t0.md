---
name: 'The $T_0$ axiom passes to the α-topology'
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~arg1.t0, result.t0]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.t0
lean_proof: fun _ ↦ TopologyByExample.NowhereDenseRefinement.t0
---
## Statement

If $X$ is [$T_0$](../properties/t0.md), so is its
[nowhere dense refinement](../operators/nowhere-dense-refinement.md).

## Proof

An open set distinguishing two points remains open in the refinement. $\blacksquare$

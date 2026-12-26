---
name: 'The $T_1$ axiom passes to the α-topology'
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~arg1.t1, result.t1]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.t1
lean_proof: fun _ ↦ TopologyByExample.NowhereDenseRefinement.t1
---
## Statement

If $X$ is [$T_1$](../properties/t1.md), so is its
[nowhere dense refinement](../operators/nowhere-dense-refinement.md).

## Proof

Each closed singleton remains closed since its complement remains open. $\blacksquare$

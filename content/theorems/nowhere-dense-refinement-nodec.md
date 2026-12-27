---
name: 'Every α-topology is nodec'
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [result.nodec]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.nodec
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
of any space is [nodec](../properties/nodec.md).

## Proof

Every nowhere dense set $E$ of the refinement is
[nowhere dense originally](nowhere-dense-refinement-nowhere-dense.md).
Thus its complement $X\setminus E$ is a basic refined open set. $\blacksquare$

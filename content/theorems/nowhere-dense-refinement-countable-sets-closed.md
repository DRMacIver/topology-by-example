---
name: Countable closed sets in the α-topology
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~arg1.countable-sets-closed, result.countable-sets-closed]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.countableSetsClosed
lean_proof: fun _ ↦ TopologyByExample.NowhereDenseRefinement.countableSetsClosed
---
## Statement

If [every countable subset is closed](../properties/countable-sets-closed.md)
in $X$, the same holds in its
[nowhere dense refinement](../operators/nowhere-dense-refinement.md).

## Proof

Every closed subset of $X$ remains closed since its complement is
still open. $\blacksquare$

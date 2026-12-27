---
name: Lindelöf deleted squares and the continuum single-point indiscrete blow-up
kind: transfer
operator: single-point-continuum-blowup
clauses:
  - [~arg1.lindelof-deleted-square, result.lindelof-deleted-square]
lean_proof: >-
  TopologyByExample.LindelofDeletedSquare.singlePointBy
status: lean
lean: TopologyByExample.LindelofDeletedSquare.singlePointBy
---
## Statement

If $X$ has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md), so does its [continuum single-point indiscrete blow-up](../operators/single-point-continuum-blowup.md).

## Proof

The map collapsing the added fibre induces the topology. Only
one fibre can have more than one point, so use the
[countable blow-up theorem](lindelof-deleted-square-inducing-countable.md). $\blacksquare$

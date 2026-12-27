---
name: Lindelöf deleted squares and the power-continuum single-point indiscrete blow-up
kind: transfer
operator: single-point-power-blowup
clauses:
  - [~arg1.lindelof-deleted-square, result.lindelof-deleted-square]
lean_proof: >-
  TopologyByExample.LindelofDeletedSquare.singlePointBy
status: lean
lean: TopologyByExample.LindelofDeletedSquare.singlePointBy
---
## Statement

If $X$ has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md), so does its [power-continuum single-point indiscrete blow-up](../operators/single-point-power-blowup.md).

## Proof

The map collapsing the added fibre induces the topology. Only
one fibre can have more than one point, so use the
[countable blow-up theorem](lindelof-deleted-square-inducing-countable.md). $\blacksquare$

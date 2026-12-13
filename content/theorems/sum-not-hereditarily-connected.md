---
name: Disjoint sums of nonempty spaces are not hereditarily connected
kind: transfer
operator: sum
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.hereditarily-connected]
status: lean
lean: TopologyByExample.GapTransfers.not_hereditarilyConnectedSpace_sum
lean_proof: "TopologyByExample.GapTransfers.not_hereditarilyConnectedSpace_sum"
---
## Statement

The [disjoint sum](../operators/sum.md) of two nonempty spaces is never [hereditarily connected](../properties/hereditarily-connected.md).

## Proof

The two summands are nonempty disjoint open sets, so neither contains the other. $\blacksquare$

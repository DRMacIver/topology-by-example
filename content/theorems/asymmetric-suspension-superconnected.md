---
name: Superconnectedness of the asymmetric suspension
kind: transfer
operator: asymmetric-suspension
clauses:
  - [result.superconnected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OrdinalSumLeft.superconnected
---
## Statement

The [asymmetric suspension](../operators/asymmetric-suspension.md)
of a nonempty space is [superconnected](../properties/superconnected.md).

## Proof

An open set containing any adjoined point contains all of the
original nonempty space. Consequently each nonempty open set
meets the original space and each adjoined point belongs to
its closure. $\blacksquare$

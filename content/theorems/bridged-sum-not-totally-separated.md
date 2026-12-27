---
name: A bridged sum is never totally separated
kind: transfer
operator: bridged-sum
clauses:
  - [~result.totally-separated]
status: lean
lean: TopologyByExample.BridgedSum.not_totallySeparated
---
## Statement

The [bridged sum](../operators/bridged-sum.md) $\operatorname{Br}(X,Y)$
is never [totally separated](../properties/totally-separated.md).

## Proof

A clopen set separating the endpoints of the joining interval would
restrict to a nonempty proper clopen subset of the interval. This
contradicts connectedness of the interval. $\blacksquare$

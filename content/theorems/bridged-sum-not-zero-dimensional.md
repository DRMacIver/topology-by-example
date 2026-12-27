---
name: A bridged sum is never zero-dimensional
kind: transfer
operator: bridged-sum
clauses:
  - [~result.zero-dimensional]
status: lean
lean: TopologyByExample.BridgedSum.not_zeroDimensional
---
## Statement

The [bridged sum](../operators/bridged-sum.md) $\operatorname{Br}(X,Y)$
is never [zero-dimensional](../properties/zero-dimensional.md).

## Proof

A clopen base would restrict to a clopen base on the embedded joining
interval. In particular the endpoint $0$ would have a clopen
neighbourhood in $[0,1]$ missing $1$. No such neighbourhood exists
because the interval is connected. $\blacksquare$

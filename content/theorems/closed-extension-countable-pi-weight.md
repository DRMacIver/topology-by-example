---
name: A closed extension has countable π-weight
kind: transfer
operator: closed-extension
clauses:
  - [result.countable-pi-weight]
status: lean
lean: TopologyByExample.CountablePiWeight.closedExtension
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ of any space
$X$ has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

The singleton consisting of the added point is open and lies in every
nonempty open set. It alone forms a $\pi$-base. $\blacksquare$

---
name: Strong connectedness with shared points
kind: transfer
operator: shared-extension
clauses:
  - [result.strongly-connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.SharedExtension.stronglyConnected
---
## Statement

The [shared extension](../operators/shared-extension.md) of every nonempty
space is [strongly connected](../properties/strongly-connected.md).

## Proof

Let $f$ be a continuous real function on the extension. Every neighbourhood
of any original point contains all shared points and its private leaf.
Thus $f$ takes the same value at that original point, its leaf and each
shared point. As there is an original point, this gives constancy on the
whole space. $\blacksquare$

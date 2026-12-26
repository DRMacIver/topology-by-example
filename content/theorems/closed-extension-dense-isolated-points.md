---
name: 'The new point in a closed extension is isolated and dense'
kind: transfer
operator: closed-extension
clauses:
  - [result.dense-isolated-points]
status: lean
lean: TopologyByExample.ClosedExtension.denseIsolated
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ has a
[dense set of isolated points](../properties/dense-isolated-points.md).

## Proof

The new singleton $\{p\}$ is open and meets every nonempty open set. $\blacksquare$

---
name: A nonempty Alexandroff duplicate has an isolated point
kind: transfer
operator: alexandroff-duplicate
conditions: [arg1.nonempty]
clauses:
  - [result.has-isolated-point]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.hasIsolatedPoint
---
## Statement

If $X$ is nonempty, its [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
has [an isolated point](../properties/has-isolated-point.md).

## Proof

Choose $x\in X$. The outer singleton $\{o(x)\}$ is clopen by definition.
$\blacksquare$

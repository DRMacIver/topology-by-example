---
name: A nonempty Alexandroff duplicate has a closed point
kind: transfer
operator: alexandroff-duplicate
conditions: [arg1.nonempty]
clauses:
  - [result.has-closed-point]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.hasClosedPoint
---
## Statement

If $X$ is nonempty, its [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
has [a closed point](../properties/has-closed-point.md).

## Proof

Choose $x\in X$. The outer singleton $\{o(x)\}$ is clopen by definition.
$\blacksquare$

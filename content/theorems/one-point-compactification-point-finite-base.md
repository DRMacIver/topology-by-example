---
name: "A point-finite base in the one-point compactification"
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.point-finite-base, arg1.compact]
  - [~arg1.point-finite-base, ~arg1.compact, result.point-finite-base]
status: lean
lean: TopologyByExample.HasPointFiniteBase.compact_of_onePoint
lean_proof: "⟨TopologyByExample.HasPointFiniteBase.compact_of_onePoint, fun h _ ↦ TopologyByExample.HasPointFiniteBase.onePoint h⟩"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of $X$ has a [point-finite base](../properties/point-finite-base.md)
if and only if $X$ is [compact](../properties/compact.md) and has a point-finite base.

## Proof

Such a base [restricts to $X$](one-point-compactification-base-conditions.md).
For $x\in X$ the set $\overline{\{x\}}$ in $X$ is then
[compact](point-finite-base-compact-point-closures.md). Its complement in
the extension is an open neighbourhood of infinity missing $x$.
A [least open neighbourhood](point-finite-base-implies-alexandrov.md)
of infinity thus consists of infinity alone, so $X$ is compact.

Conversely, compactness makes the added point isolated.
Append its singleton to the given base. $\blacksquare$

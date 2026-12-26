---
name: Four projective covering properties of a sum
kind: transfer
operator: sum
clauses:
  - [~arg1.projectively-sigma-compact, ~arg2.projectively-sigma-compact, result.projectively-sigma-compact]
  - [~result.projectively-sigma-compact, arg1.projectively-sigma-compact]
  - [~result.projectively-sigma-compact, arg2.projectively-sigma-compact]
  - [~arg1.projectively-menger, ~arg2.projectively-menger, result.projectively-menger]
  - [~result.projectively-menger, arg1.projectively-menger]
  - [~result.projectively-menger, arg2.projectively-menger]
  - [~arg1.projectively-rothberger, ~arg2.projectively-rothberger, result.projectively-rothberger]
  - [~result.projectively-rothberger, arg1.projectively-rothberger]
  - [~result.projectively-rothberger, arg2.projectively-rothberger]
  - [~arg1.projectively-hurewicz, ~arg2.projectively-hurewicz, result.projectively-hurewicz]
  - [~result.projectively-hurewicz, arg1.projectively-hurewicz]
  - [~result.projectively-hurewicz, arg2.projectively-hurewicz]
lean_proof: >-
  ⟨fun h k ↦ TopologyByExample.Projectively.sigmaCompact_additive.sum h k,
  fun h ↦ (TopologyByExample.Projectively.sigmaCompact_stable.summands h).1,
  fun h ↦ (TopologyByExample.Projectively.sigmaCompact_stable.summands h).2,
  fun h k ↦ TopologyByExample.Projectively.menger_additive.sum h k,
  fun h ↦ (TopologyByExample.Projectively.menger_stable.summands h).1,
  fun h ↦ (TopologyByExample.Projectively.menger_stable.summands h).2,
  fun h k ↦ TopologyByExample.Projectively.rothberger_additive.sum h k,
  fun h ↦ (TopologyByExample.Projectively.rothberger_stable.summands h).1,
  fun h ↦ (TopologyByExample.Projectively.rothberger_stable.summands h).2,
  fun h k ↦ TopologyByExample.Projectively.hurewicz_additive.sum h k,
  fun h ↦ (TopologyByExample.Projectively.hurewicz_stable.summands h).1,
  fun h ↦ (TopologyByExample.Projectively.hurewicz_stable.summands h).2⟩
status: lean
lean: TopologyByExample.Projectively.Stable.sum_iff
---
## Statement

For each of the properties [projectively σ-compact](../properties/projectively-sigma-compact.md),
[projectively Menger](../properties/projectively-menger.md), [projectively Rothberger](../properties/projectively-rothberger.md)
and [projectively Hurewicz](../properties/projectively-hurewicz.md), the [sum](../operators/sum.md)
$X\sqcup Y$ has that property if and only if both $X$ and $Y$ have it.

## Proof

Each nonempty summand is a continuous image of the sum. Collapse
the other summand to one point of the given one. Thus the properties
[pass to that summand](projective-selection-continuous-images.md),
and the empty summand has all four properties. Conversely, apply
[countable additivity](projective-selection-countable-covers.md)
to the two summands. $\blacksquare$

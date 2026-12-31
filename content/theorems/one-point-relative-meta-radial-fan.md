---
name: 'Radiality and fan tightness pass to the one-point compactification of a locally relatively compact meta-Lindelöf space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.locally-relatively-compact, ~arg1.meta-lindelof, ~arg1.radial, result.radial]
  - [~arg1.locally-relatively-compact, ~arg1.meta-lindelof, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.locally-relatively-compact, ~arg1.meta-lindelof, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.fan_relative_meta
lean_proof: >-
  ⟨fun l m ↦ @TopologyByExample.Alpha.radial_relative_meta X t l m,
  fun l m ↦ @TopologyByExample.Alpha.fan_relative_meta X t .fin l m,
  fun l m ↦ @TopologyByExample.Alpha.fan_relative_meta X t .one l m⟩
---
## Statement

For a [locally relatively compact](../properties/locally-relatively-compact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space $X$,
[radiality](../properties/radial.md),
[countable fan tightness](../properties/countable-fan-tightness.md)
and [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
each pass from $X$ to its
[one-point compactification](../operators/one-point-compactification.md).

## Proof

Only $\infty$ needs checking, since $X$ is open. Given sets $A_n$
with $\infty\in\overline{A_n}$, apply the [point-countable cover
argument](one-point-relative-meta-countable-selection.md) to the
families of singletons from each $A_n$. This gives $a_n\in A_n$
converging to $\infty$, which witnesses either fan property.
Taking all $A_n$ equal also gives radiality at $\infty$.
$\blacksquare$

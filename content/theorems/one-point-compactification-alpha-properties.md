---
name: The $\alpha$-properties and one-point compactification
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.compact, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.anticompact, ~arg1.alpha-1, result.alpha-1]
  - [~result.alpha-1, arg1.alpha-1]
  - [~arg1.compact, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.anticompact, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~result.alpha-1-5, arg1.alpha-1-5]
  - [~arg1.compact, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.anticompact, ~arg1.alpha-2, result.alpha-2]
  - [~result.alpha-2, arg1.alpha-2]
  - [~arg1.compact, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.anticompact, ~arg1.alpha-3, result.alpha-3]
  - [~result.alpha-3, arg1.alpha-3]
  - [~arg1.compact, ~arg1.alpha-4, result.alpha-4]
  - [~arg1.anticompact, ~arg1.alpha-4, result.alpha-4]
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.SequenceCompactification.alpha_iff (k := .one) (.inl h)).mpr,
  fun h ↦ (TopologyByExample.SequenceCompactification.alpha_iff (k := .one) (.inr h)).mpr,
  TopologyByExample.SequenceCompactification.alpha_reflect,
  fun h ↦ (TopologyByExample.SequenceCompactification.alpha_iff (k := .half) (.inl h)).mpr,
  fun h ↦ (TopologyByExample.SequenceCompactification.alpha_iff (k := .half) (.inr h)).mpr,
  TopologyByExample.SequenceCompactification.alpha_reflect,
  fun h ↦ (TopologyByExample.SequenceCompactification.alpha_iff (k := .two) (.inl h)).mpr,
  fun h ↦ (TopologyByExample.SequenceCompactification.alpha_iff (k := .two) (.inr h)).mpr,
  TopologyByExample.SequenceCompactification.alpha_reflect,
  fun h ↦ (TopologyByExample.SequenceCompactification.alpha_iff (k := .three) (.inl h)).mpr,
  fun h ↦ (TopologyByExample.SequenceCompactification.alpha_iff (k := .three) (.inr h)).mpr,
  TopologyByExample.SequenceCompactification.alpha_reflect,
  fun h ↦ (TopologyByExample.SequenceCompactification.alpha_iff (k := .four) (.inl h)).mpr,
  fun h ↦ (TopologyByExample.SequenceCompactification.alpha_iff (k := .four) (.inr h)).mpr⟩
status: lean
lean: TopologyByExample.SequenceCompactification.alpha_iff
---
## Statement

Each of [$\alpha_1$](../properties/alpha-1.md), [$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md) passes
from the [one-point compactification](../operators/one-point-compactification.md) of $X$ to $X$.
If $X$ is [compact](../properties/compact.md) or [anticompact](../properties/anticompact.md), each property
also passes from $X$ to its compactification.

## Proof

The original space is a [subspace](alpha-properties-hereditary.md).
If $X$ is compact, its complement in the compactification is open and
the added point is isolated. If $X$ is anticompact, each neighbourhood
of the added point contains the complement of a compact subset of $X$,
so it is cofinite. Apply the
[finite extension theorem](alpha-properties-finite-extension.md). $\blacksquare$

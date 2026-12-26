---
name: The $\alpha$-properties of the cofinite-point extension
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.alpha-1, result.alpha-1]
  - [~result.alpha-1, arg1.alpha-1]
  - [~arg1.alpha-1-5, result.alpha-1-5]
  - [~result.alpha-1-5, arg1.alpha-1-5]
  - [~arg1.alpha-2, result.alpha-2]
  - [~result.alpha-2, arg1.alpha-2]
  - [~arg1.alpha-3, result.alpha-3]
  - [~result.alpha-3, arg1.alpha-3]
  - [~arg1.alpha-4, result.alpha-4]
  - [~result.alpha-4, arg1.alpha-4]
lean_proof: >-
  ⟨(TopologyByExample.CofinitePoint.selection_alpha (k := .one)).mpr,
  (TopologyByExample.CofinitePoint.selection_alpha (k := .one)).mp,
  (TopologyByExample.CofinitePoint.selection_alpha (k := .half)).mpr,
  (TopologyByExample.CofinitePoint.selection_alpha (k := .half)).mp,
  (TopologyByExample.CofinitePoint.selection_alpha (k := .two)).mpr,
  (TopologyByExample.CofinitePoint.selection_alpha (k := .two)).mp,
  (TopologyByExample.CofinitePoint.selection_alpha (k := .three)).mpr,
  (TopologyByExample.CofinitePoint.selection_alpha (k := .three)).mp,
  (TopologyByExample.CofinitePoint.selection_alpha (k := .four)).mpr,
  (TopologyByExample.CofinitePoint.selection_alpha (k := .four)).mp⟩
status: lean
lean: TopologyByExample.CofinitePoint.selection_alpha
---
## Statement

For each of [$\alpha_1$](../properties/alpha-1.md), [$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md),
the [cofinite-point extension](../operators/cofinite-point.md) of $X$ has the property if and only if $X$ does.

## Proof

The added point has only cofinite neighbourhoods. Apply the
[finite extension theorem](alpha-properties-finite-extension.md)
to the original subspace. $\blacksquare$

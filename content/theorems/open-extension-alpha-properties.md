---
name: The $\alpha$-properties of the open extension
kind: transfer
operator: open-extension
clauses:
  - [~arg1.alpha-1-5, result.alpha-1-5]
  - [~result.alpha-1-5, arg1.alpha-1-5]
  - [~arg1.alpha-2, result.alpha-2]
  - [~result.alpha-2, arg1.alpha-2]
  - [~arg1.alpha-4, result.alpha-4]
lean_proof: >-
  ⟨(TopologyByExample.OpenExtension.selection_alpha (k := .half)).mpr,
  (TopologyByExample.OpenExtension.selection_alpha (k := .half)).mp,
  (TopologyByExample.OpenExtension.selection_alpha (k := .two)).mpr,
  (TopologyByExample.OpenExtension.selection_alpha (k := .two)).mp,
  (TopologyByExample.OpenExtension.selection_alpha (k := .four)).mpr⟩
status: lean
lean: TopologyByExample.OpenExtension.selection_alpha
---
## Statement

For each of [$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md)
and [$\alpha_4$](../properties/alpha-4.md),
the [open extension](../operators/open-extension.md) of $X$ has the property if and only if $X$ does.

## Proof

The added point has the whole extension as its only neighbourhood. Apply the
[finite extension theorem](alpha-properties-finite-extension.md)
to the original subspace. $\blacksquare$

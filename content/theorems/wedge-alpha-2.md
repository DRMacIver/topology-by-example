---
name: 'The $\alpha_2$ property of closed-point wedges'
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.alpha-2, ~arg2.alpha-2, result.alpha-2]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.alpha-2, arg1.alpha-2]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.alpha-2, arg2.alpha-2]
status: lean
lean: TopologyByExample.Alpha.wedge_iff
lean_proof: >-
  ⟨fun hx hy a b ↦ (TopologyByExample.Alpha.wedge_iff (hy := hx) (hz := hy) (k := .two) (.inl rfl)).mpr ⟨a, b⟩,
   fun hx hy h ↦ ((TopologyByExample.Alpha.wedge_iff (hy := hx) (hz := hy) (k := .two) (.inl rfl)).mp h).1,
   fun hx hy h ↦ ((TopologyByExample.Alpha.wedge_iff (hy := hx) (hz := hy) (k := .two) (.inl rfl)).mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
Their [wedge](../operators/wedge.md) has
[$\alpha_2$](../properties/alpha-2.md) if and only if both summands do.

## Proof

Each summand embeds in the wedge, so
[heredity](alpha-properties-hereditary.md) gives the forward implication.
The copies of the summands are closed since the identified points
are closed, and together they cover the wedge. Apply the
[closed union theorem](alpha-2-closed-cover.md) for the converse.
$\blacksquare$

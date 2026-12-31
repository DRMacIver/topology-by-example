---
name: 'The $\alpha_3$ property of closed-point wedges'
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.alpha-3, ~arg2.alpha-3, result.alpha-3]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.alpha-3, arg1.alpha-3]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.alpha-3, arg2.alpha-3]
status: lean
lean: TopologyByExample.Alpha.wedge_iff
lean_proof: >-
  ⟨fun hx hy a b ↦ (TopologyByExample.Alpha.wedge_iff (hy := hx) (hz := hy) (k := .three) (.inr (.inl rfl))).mpr ⟨a, b⟩,
   fun hx hy h ↦ ((TopologyByExample.Alpha.wedge_iff (hy := hx) (hz := hy) (k := .three) (.inr (.inl rfl))).mp h).1,
   fun hx hy h ↦ ((TopologyByExample.Alpha.wedge_iff (hy := hx) (hz := hy) (k := .three) (.inr (.inl rfl))).mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
Their [wedge](../operators/wedge.md) has
[$\alpha_3$](../properties/alpha-3.md) if and only if both summands do.

## Proof

Each summand embeds in the wedge, so
[heredity](alpha-properties-hereditary.md) gives the forward implication.
The copies of the summands are closed since the identified points
are closed, and together they cover the wedge. Apply the
[closed union theorem](alpha-3-4-closed-cover.md) for the converse.
$\blacksquare$

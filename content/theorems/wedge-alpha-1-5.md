---
name: 'A closed-point wedge has $\alpha_{1.5}$ exactly when both summands do'
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.alpha-1-5, ~arg2.alpha-1-5, result.alpha-1-5]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.alpha-1-5, arg1.alpha-1-5]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.alpha-1-5, arg2.alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.half_wedge_iff
lean_proof: >-
  ⟨fun hx hy a b ↦ (TopologyByExample.Alpha.half_wedge_iff (hy := hx) (hz := hy)).mpr ⟨a, b⟩,
   fun hx hy h ↦ ((TopologyByExample.Alpha.half_wedge_iff (hy := hx) (hz := hy)).mp h).1,
   fun hx hy h ↦ ((TopologyByExample.Alpha.half_wedge_iff (hy := hx) (hz := hy)).mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
Their [wedge](../operators/wedge.md) has
[$\alpha_{1.5}$](../properties/alpha-1-5.md) if and only if both summands do.

## Proof

Each summand embeds in the wedge, so
[heredity](alpha-properties-hereditary.md) gives the forward implication.
The copies of the summands are closed since the identified points
are closed, and together they cover the wedge. Apply the
[closed union theorem](alpha-1-5-closed-cover.md) for the converse.
$\blacksquare$

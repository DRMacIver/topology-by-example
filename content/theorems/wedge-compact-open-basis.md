---
name: Closed-point wedges and bases of compact open sets
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.compact-open-basis, ~arg2.compact-open-basis, result.compact-open-basis]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.compact-open-basis, arg1.compact-open-basis]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.compact-open-basis, arg2.compact-open-basis]
status: lean
lean: TopologyByExample.ClosedPointWedge.prespectralSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.prespectralSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.prespectralSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.prespectralSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md),
the [closed-point wedge](../operators/wedge.md) has a
[basis of compact open sets](../properties/compact-open-basis.md) if and
only if both $X$ and $Y$ do.

## Proof

Intersecting a compact open basis with a closed subspace gives a compact
open basis there. This applies to each summand.

Conversely, at the point of attachment, refine any open neighbourhood
on each side to a compact open neighbourhood in that summand. Their union
is open in the wedge and compact as the union of two compact sets.
Away from the point of attachment, first remove that closed point from
the given neighbourhood. A compact open refinement in the remaining
summand is already open in the wedge. $\blacksquare$

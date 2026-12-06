---
name: Closed-point wedges and cardinality at most continuum
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.cardinality-at-most-c, ~arg2.cardinality-at-most-c, result.cardinality-at-most-c]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.cardinality-at-most-c, arg2.cardinality-at-most-c]
status: lean
lean: TopologyByExample.CompactHausdorff.wedge_cardinalityAtMostContinuum_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_cardinalityAtMostContinuum_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_cardinalityAtMostContinuum_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_cardinalityAtMostContinuum_iff).mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ satisfies [cardinality at most continuum](../properties/cardinality-at-most-c.md) if and only if both $X$ and $Y$ do.

## Proof

Because both canonical inclusions $X \hookrightarrow X \vee Y$ and $Y \hookrightarrow X \vee Y$ are closed embeddings covering $X \vee Y$ and meeting only at the closed glued point, the property passes both to the closed union $X \vee Y$ and back to each summand. $\blacksquare$

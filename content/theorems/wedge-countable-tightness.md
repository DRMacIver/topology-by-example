---
name: Closed-point wedges and countable tightness
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.countable-tightness, ~arg2.countable-tightness, result.countable-tightness]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.countable-tightness, arg1.countable-tightness]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.countable-tightness, arg2.countable-tightness]
status: lean
lean: TopologyByExample.CompactHausdorff.wedge_countablyTight_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_countablyTight_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_countablyTight_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_countablyTight_iff).mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ satisfies [countable tightness](../properties/countable-tightness.md) if and only if both $X$ and $Y$ do.

## Proof

Because both canonical inclusions $X \hookrightarrow X \vee Y$ and $Y \hookrightarrow X \vee Y$ are closed embeddings covering $X \vee Y$ and meeting only at the closed glued point, the property passes both to the closed union $X \vee Y$ and back to each summand. $\blacksquare$

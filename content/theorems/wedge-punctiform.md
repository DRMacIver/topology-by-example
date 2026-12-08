---
name: Closed-point wedges and punctiformity
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.punctiform, ~arg2.punctiform, result.punctiform]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.punctiform, arg1.punctiform]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.punctiform, arg2.punctiform]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_punctiform_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_punctiform_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_punctiform_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_punctiform_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is [punctiform](../properties/punctiform.md) if and only if both $X$ and $Y$ are punctiform.

## Proof

Every compact connected subset of $X \vee Y$ meets each closed summand in a compact connected piece, and each summand embeds closed into $X \vee Y$. $\blacksquare$

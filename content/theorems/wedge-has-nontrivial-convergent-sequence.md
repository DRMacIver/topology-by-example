---
name: Closed-point wedges and having a nontrivial convergent sequence
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.has-nontrivial-convergent-sequence, result.has-nontrivial-convergent-sequence]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.has-nontrivial-convergent-sequence, result.has-nontrivial-convergent-sequence]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.has-nontrivial-convergent-sequence, arg1.has-nontrivial-convergent-sequence, arg2.has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.CompactHausdorff.wedge_hasNontrivialConvergentSequence_iff
lean_proof: "⟨fun hX hY h1 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_hasNontrivialConvergentSequence_iff).mpr (Or.inl h1), fun hX hY h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_hasNontrivialConvergentSequence_iff).mpr (Or.inr h2), fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_hasNontrivialConvergentSequence_iff).mp h⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ satisfies [having a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) if and only if at least one of $X$ or $Y$ does.

## Proof

Each summand embeds into $X \vee Y$ as a closed subspace, giving the forward implication. Conversely, since $X \vee Y$ is covered by the two closed summands $X$ and $Y$, any copy of $\beta\mathbb{N}$ or nontrivial convergent sequence in $X \vee Y$ restricts to one of the two summands. $\blacksquare$

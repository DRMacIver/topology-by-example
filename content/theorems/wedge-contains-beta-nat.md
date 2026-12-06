---
name: Closed-point wedges and containing a copy of βℕ
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.contains-beta-nat, result.contains-beta-nat]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.contains-beta-nat, result.contains-beta-nat]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.contains-beta-nat, arg1.contains-beta-nat, arg2.contains-beta-nat]
status: lean
lean: TopologyByExample.CompactHausdorff.wedge_containsBetaNat_iff
lean_proof: "⟨fun hX hY h1 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_containsBetaNat_iff).mpr (Or.inl h1), fun hX hY h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_containsBetaNat_iff).mpr (Or.inr h2), fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_containsBetaNat_iff).mp h⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ satisfies [containing a copy of βℕ](../properties/contains-beta-nat.md) if and only if at least one of $X$ or $Y$ does.

## Proof

Each summand embeds into $X \vee Y$ as a closed subspace, giving the forward implication. Conversely, since $X \vee Y$ is covered by the two closed summands $X$ and $Y$, any copy of $\beta\mathbb{N}$ or nontrivial convergent sequence in $X \vee Y$ restricts to one of the two summands. $\blacksquare$

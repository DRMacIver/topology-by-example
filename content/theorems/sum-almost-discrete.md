---
name: Disjoint sums and almost discrete spaces
kind: transfer
operator: sum
clauses:
  - [~arg1.almost-discrete, ~arg2.discrete, result.almost-discrete]
  - [~arg1.discrete, ~arg2.almost-discrete, result.almost-discrete]
  - [~result.almost-discrete, arg1.almost-discrete, arg1.discrete]
  - [~result.almost-discrete, arg2.almost-discrete, arg2.discrete]
  - [~result.almost-discrete, ~arg1.almost-discrete, ~arg2.almost-discrete]
  - [~result.almost-discrete, ~arg1.discrete, ~arg2.discrete]
status: lean
lean: TopologyByExample.GapTransfers.almostDiscreteSpace_sum_iff
lean_proof: "⟨fun h1 h2 ↦ (let _ := h1; let _ := h2; TopologyByExample.GapTransfers.almostDiscreteSpace_sum_of_left), fun h1 h2 ↦ (let _ := h1; let _ := h2; TopologyByExample.GapTransfers.almostDiscreteSpace_sum_of_right), fun h ↦ (TopologyByExample.GapTransfers.almostDiscreteSpace_sum_iff.1 h).imp And.left And.left, fun h ↦ (TopologyByExample.GapTransfers.almostDiscreteSpace_sum_iff.1 h).elim (fun x ↦ Or.inr x.2) (fun x ↦ Or.inl x.2), fun h h1 h2 ↦ (TopologyByExample.GapTransfers.almostDiscreteSpace_sum_iff.1 h).elim (fun x ↦ let _ := x.2; let ⟨p, hp, _⟩ := h2.exists_not_isOpen_singleton; hp (isOpen_discrete {p})) (fun x ↦ let _ := x.1; let ⟨p, hp, _⟩ := h1.exists_not_isOpen_singleton; hp (isOpen_discrete {p})), fun h h1 h2 ↦ (TopologyByExample.GapTransfers.almostDiscreteSpace_sum_iff.1 h).elim (fun x ↦ let _ := h1; let ⟨p, hp, _⟩ := x.1.exists_not_isOpen_singleton; hp (isOpen_discrete {p})) (fun x ↦ let _ := h2; let ⟨p, hp, _⟩ := x.2.exists_not_isOpen_singleton; hp (isOpen_discrete {p}))⟩"
---
## Statement

The [disjoint sum](../operators/sum.md) $X \oplus Y$ is [almost discrete](../properties/almost-discrete.md) if and only if one summand is almost discrete and the other is [discrete](../properties/discrete.md).

## Proof

A point of $X \oplus Y$ is isolated if and only if it is isolated in its summand, so $X \oplus Y$ has a unique non-isolated point if and only if one summand has a unique non-isolated point and the other has none. $\blacksquare$

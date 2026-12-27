/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Finite
public import TopologyByExample.Theorems.Banach.Sequence.Supremum
public import TopologyByExample.Theorems.Banach.General.Hilbert

/-!
# Homeomorphism classification of scalar ℓᵖ spaces

Finite exponents remember exactly the cardinality of the index set.
For infinite index sets and the supremum norm, the invariant is the
cardinality of the power set. The two tests also compare different
exponents and different universes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinal Cardinals
open scoped ENNReal ZeroAtInfty lp

universe u v w z

variable {I : Type u} {J : Type v} {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)]

/-- The power set appears only in the supremum norm. -/
theorem density_real_lp_infinite (I : Type u) [Infinite I] (p : ℝ≥0∞) [Fact (1 ≤ p)] :
    density ℓ^p(I, ℝ) = if p = ∞ then 2 ^ #I else #I := by
  split
  · subst p
    simpa only [lift_uzero] using density_lInfty_of_separable I ℝ
  next hp => exact (density_real_lp I hp).trans (card_eq_mk _)

/-- A comparison that includes ℓ∞, distinct exponents and the zero space. -/
theorem real_lp_homeomorph_iff :
    Nonempty (ℓ^p(I, ℝ) ≃ₜ ℓ^q(J, ℝ)) ↔
      (Finite I ∧ Finite J ∧ Nonempty (I ≃ J)) ∨
      (Infinite I ∧ Infinite J ∧
        lift.{v} (if p = ∞ then 2 ^ #I else #I) = lift.{u} (if q = ∞ then 2 ^ #J else #J)) := by
  rw [banach_homeomorph_iff_lift, finiteDimensional_real_lp_iff,
    finiteDimensional_real_lp_iff, not_finite_iff_infinite, not_finite_iff_infinite,
    finrank_real_lp, finrank_real_lp]
  apply or_congr <;> apply and_congr_right <;> intro hi <;> apply and_congr_right <;> intro hj
  · let := Fintype.ofFinite I
    let := Fintype.ofFinite J
    rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Fintype.card_eq]
  rw [density_real_lp_infinite, density_real_lp_infinite]

/-- For finite exponents equality of the index cardinalities is necessary
and sufficient, including the empty and finite cases. -/
theorem real_lp_homeomorph_iff_equiv (hp : p ≠ ∞) (hq : q ≠ ∞) :
    Nonempty (ℓ^p(I, ℝ) ≃ₜ ℓ^q(J, ℝ)) ↔ Nonempty (I ≃ J) := by
  rw [real_lp_homeomorph_iff, ite_eq_right hp, ite_eq_right hq, lift_mk_eq']
  refine ⟨fun h ↦ h.elim (fun h ↦ h.2.2) (fun h ↦ h.2.2), fun ⟨e⟩ ↦ ?_⟩
  cases finite_or_infinite I
  · exact .inl ⟨inferInstance, Finite.of_equiv I e, ⟨e⟩⟩
  exact .inr ⟨inferInstance, Infinite.of_injective _ e.injective, ⟨e⟩⟩

/-- Equality of power-set cardinalities is the exact criterion for
infinite-index ℓ∞ spaces. -/
theorem real_lInfty_homeomorph_iff [Infinite I] [Infinite J] :
    Nonempty (ℓ^∞(I, ℝ) ≃ₜ ℓ^∞(J, ℝ)) ↔ Nonempty (Set I ≃ Set J) := by
  simp only [real_lp_homeomorph_iff, not_finite_iff_infinite.mpr (inferInstance : Infinite I),
    false_and, false_or, ‹Infinite I›,
    ‹Infinite J›, true_and, ite_true, ← Cardinal.mk_set, lift_mk_eq']

end TopologyByExample.Banach

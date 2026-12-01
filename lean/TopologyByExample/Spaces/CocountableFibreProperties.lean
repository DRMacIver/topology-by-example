/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CocountableFibreSpace
public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.ChartCardinality

/-!
# The cocountable-fibre attachment over two copies of the reals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Cardinal Topology TopologicalSpace
namespace TopologyByExample.CocountableFibre

/-- The concrete fibre attachment with a continuum-sized lower layer. -/
abbrev RealSpace := FilterAttachment.Space (attaching (ℝ ⊕ ℝ))

instance : Nonempty RealSpace := ⟨.lower (.inl 0)⟩

/-- Its isolated lower layer splits into two uncountable sets. -/
theorem real_not_extremallyDisconnected : ¬ ExtremallyDisconnected RealSpace := by
  apply not_extremallyDisconnected_of_split (ℝ ⊕ ℝ) (range Sum.inl)
  · intro h
    have hc := h.preimage (Sum.inl_injective : Function.Injective (Sum.inl : ℝ → ℝ ⊕ ℝ))
    have he : Sum.inl ⁻¹' (range (Sum.inl : ℝ → ℝ ⊕ ℝ)) = Set.univ := by ext x; simp
    rw [he] at hc
    exact Set.not_countable_univ hc
  · intro h
    have hc := h.preimage (Sum.inr_injective : Function.Injective (Sum.inr : ℝ → ℝ ⊕ ℝ))
    have he : Sum.inr ⁻¹' (range (Sum.inl : ℝ → ℝ ⊕ ℝ))ᶜ = Set.univ := by ext x; simp
    rw [he] at hc
    exact Set.not_countable_univ hc

/-- Forgetting the topology identifies the two layers with a disjoint sum. -/
def realEquivSum : RealSpace ≃ ((ℝ ⊕ ℝ) ⊕ ((ℝ ⊕ ℝ) → ℕ)) where
  toFun
    | .lower b => Sum.inl b
    | .upper f => Sum.inr f
  invFun
    | .inl b => .lower b
    | .inr f => .upper f
  left_inv x := by cases x <;> rfl
  right_inv x := by cases x <;> rfl

/-- The upper layer, and hence the whole space, has cardinality two to continuum. -/
theorem real_cardinal : #RealSpace = 2 ^ 𝔠 := by
  simp only [mk_congr realEquivSum, mk_sum, mk_arrow, mk_real, lift_id,
    continuum_add_self, mk_nat]
  rw [power_eq_two_power aleph0_le_continuum (show 2 ≤ ℵ₀ from natCast_le_aleph0)
    aleph0_le_continuum]
  exact add_eq_right (aleph0_le_continuum.trans (cantor 𝔠).le) (cantor 𝔠).le

/-- The fibre attachment has cardinality at most two to continuum. -/
theorem real_cardinalityAtMostTwoToContinuum : #RealSpace ≤ 2 ^ 𝔠 := real_cardinal.le

/-- The fibre attachment is strictly larger than continuum. -/
theorem real_not_cardinalityContinuum : ¬ CardinalityContinuum RealSpace := by
  unfold CardinalityContinuum
  rw [real_cardinal]
  exact (cantor 𝔠).ne'

/-- The fibre attachment is not smaller than continuum. -/
theorem real_not_cardinalityLessThanContinuum : ¬ CardinalityLessThanContinuum RealSpace := by
  unfold CardinalityLessThanContinuum
  rw [real_cardinal]
  exact not_lt_of_ge (cantor 𝔠).le

end TopologyByExample.CocountableFibre

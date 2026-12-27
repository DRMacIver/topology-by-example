/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerBounding
public import TopologyByExample.Spaces.SplitPowerWeight

/-!
# Admissible splitting sets below the bounding number

Insert both digits after each original digit. On the resulting
copy of Cantor space take a subset of the prescribed cardinality
and close under replacing finite prefixes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open Cardinal Cardinals CardinalCharacteristics OpenProblems.Solutions.TbeOp0149

/-- Interleave the two constant patterns with a prescribed digit sequence. -/
def pattern (x : Cantor) : Cantor := fun n ↦
  if n % 3 = 0 then x (n / 3) else decide (n % 3 = 1)

theorem pattern_inj : Injective pattern := by
  intro x y h
  funext n
  have he := congrFun h (3 * n)
  simpa [pattern] using he

theorem pattern_both (x : Cantor) (b : Bool) (n : ℕ) :
    ∃ i, n ≤ i ∧ pattern x i = b := by
  cases b
  · exact ⟨3 * n + 2, by omega, by simp [pattern]⟩
  exact ⟨3 * n + 1, by omega, by simp [pattern]⟩

theorem exists_size {κ : Cardinal.{0}} (hk : ℵ₀ < κ) (hl : κ < boundingNumber) :
    ∃ A : SplitSet, #A.Y = κ := by
  have hm : κ ≤ #Cantor := (hl.le.trans boundingNumber_le_continuum).trans_eq cantor_card.symm
  obtain ⟨B, he⟩ := le_mk_iff_exists_set.mp hm
  let Y := ⋃ x ∈ B, {y | TailEq y (pattern x)}
  have hs : TailSaturated Y := by
    intro x y hxy hx
    obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨z, hz, hxy.symm.trans hxz⟩
  have hn : NoEventuallyConst Y := by
    intro y hy b n
    obtain ⟨x, -, m, l, h⟩ := mem_iUnion₂.mp hy
    obtain ⟨i, hi, he⟩ := pattern_both x b (l + n)
    refine ⟨m + (i - l), by omega, ?_⟩
    rw [h, show l + (i - l) = i by omega, he]
  have hy : #Y = κ := by
    apply le_antisymm
    · refine (mk_biUnion_le (fun x ↦ {y | TailEq y (pattern x)}) B).trans
        ((mul_le_mul' he.le (ciSup_le' ?_)).trans_eq (mul_eq_self hk.le))
      exact fun x ↦
        (le_aleph0_iff_set_countable.mpr (countable_tailClass (pattern x.val))).trans hk.le
    have hp : pattern '' B ⊆ Y := by
      rintro _ ⟨x, hx, rfl⟩
      exact mem_iUnion₂.mpr ⟨x, hx, TailEq.refl _⟩
    exact he.ge.trans ((mk_image_eq (s := B) pattern_inj).ge.trans (mk_le_mk_of_subset hp))
  have hu : ¬Y.Countable := fun h ↦ hk.not_ge (hy.ge.trans (le_aleph0_iff_set_countable.mpr h))
  exact ⟨⟨Y, hs, hn, small_lambda (hy.trans_lt hl), hu⟩, hy⟩

theorem exists_weight {κ : Cardinal.{0}} (hk : ℵ₀ < κ) (hl : κ < boundingNumber) :
    ∃ A : SplitSet, ∀ (I : Type) [Nonempty I] [Countable I], weight (I → A.Point) = κ := by
  obtain ⟨A, he⟩ := exists_size hk hl
  exact ⟨A, fun I _ _ ↦ (A.weight_countable I).trans he⟩

end TopologyByExample.SplitPower

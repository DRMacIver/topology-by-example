/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Jakovlev.RankedCuts

/-!
# Scheduling countable sets in columns

Under CH each column has at most ℵ₁ obligations. Give each obligation an
uncountable pool of positions in that column and choose a position later
than each of its points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LongRanked

theorem mk_row : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1).ToType = _
  rw [mk_toType, Ordinal.card_omega]

theorem mk_stage : #Stage = Order.succ ℵ₁ := by
  change #(Col × OmegaOne) = _
  rw [mk_prod, lift_id, lift_id, mk_col, mk_row]
  exact mul_eq_left (aleph0_lt_aleph_one.le.trans (Order.le_succ _)) (Order.le_succ _)
    aleph0_lt_aleph_one.ne_bot

theorem mk_bounded (a : Col) : #{x | col x ≤ a} ≤ ℵ₁ := by
  let I := {x | col x ≤ a}
  have : NoMaxOrder Col := Cardinal.noMaxOrder
    (aleph0_lt_aleph_one.le.trans (Order.le_succ _))
  obtain ⟨b, hb⟩ := exists_gt a
  let f (p : I) : Iio b × OmegaOne := (⟨col p, lt_of_le_of_lt p.property hb⟩, (ofLex p.val).2)
  have hi : Injective f := fun p q h ↦ Subtype.ext <| ofLex.injective <|
    Prod.ext (congrArg Subtype.val (Prod.mk.inj h).1) (Prod.mk.inj h).2
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_row]
  exact mul_le_of_le aleph0_lt_aleph_one.le (mk_col_interval _) le_rfl

/-- There is room in any column for all the sets first reaching it. -/
theorem positions (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) (a : Col) :
    ∃ c : {T | Reaches a T} ↪ OmegaOne, ∀ T, T.val ⊆ Iio (toLex (a, c T)) := by
  classical
  let I := {x | col x ≤ a}
  let J := {T | Reaches a T}
  choose f hf using fun T : J ↦ T.property.1.exists_eq_range T.property.2.1.nonempty
  let g (T : J) (n : ℕ) : I := ⟨f T n, T.property.2.2.1 _ ((hf T).ge (mem_range_self _))⟩
  have hi : Injective g := by
    intro T R h
    have he : f T = f R := funext fun n ↦ congrArg Subtype.val (congrFun h n)
    exact Subtype.ext (by rw [hf T, hf R, he])
  have hm : #J ≤ ℵ₁ := by
    refine (mk_le_of_injective hi).trans ?_
    rw [← power_def, mk_nat]
    refine (power_le_power_right (mk_bounded a)).trans ?_
    rw [← hCH, continuum_power_aleph0]
  obtain ⟨e⟩ : Nonempty (J × OmegaOne ↪ OmegaOne) := by
    rw [← Cardinal.le_def, mk_prod, lift_id, lift_id, mk_row]
    exact mul_le_of_le aleph0_lt_aleph_one.le hm le_rfl
  have hpos (T : J) : ∃ i : OmegaOne, ∀ y ∈ T.val, (ofLex y).2 < e (T, i) := by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
      (T.property.1.image fun y ↦ (ofLex y).2)
    suffices ∃ i, b < e (T, i) by
      obtain ⟨i, hi⟩ := this
      exact ⟨i, fun y hy ↦ (hb (mem_image_of_mem _ hy)).trans_lt hi⟩
    by_contra! hu
    let p (i : OmegaOne) : Iic b := ⟨e (T, i), hu i⟩
    have hp : Injective p := fun _ _ h ↦ (Prod.mk.inj (e.injective (congrArg Subtype.val h))).2
    have hl := (mk_le_of_injective hp).trans (le_aleph0_iff_set_countable.mpr
      (OmegaOne.countable_Iic b))
    rw [mk_row] at hl
    exact aleph0_lt_aleph_one.not_ge hl
  choose d hd using hpos
  refine ⟨⟨fun T ↦ e (T, d T), fun _ _ h ↦ (Prod.mk.inj (e.injective h)).1⟩,
    fun T y hy ↦ Prod.Lex.lt_iff.mpr ?_⟩
  exact (T.property.2.2.1 y hy).lt_or_eq.imp_right fun he ↦ ⟨he, hd T y hy⟩

/-- An assignment treating a subset of every infinite set. -/
theorem schedule (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ S : Stage → Set Stage,
      (∀ x, S x = ∅ ∨ Reaches (col x) (S x)) ∧
      ∀ A : Set Stage, A.Infinite → ∃ x, S x ⊆ A ∧ (S x).Infinite ∧ S x ⊆ Iio x := by
  classical
  choose c hc using positions hCH
  let S (x : Stage) := ⋃ (T : {T | Reaches (col x) T}) (_ : c (col x) T = (ofLex x).2), T.val
  have he (a : Col) (T : {T | Reaches a T}) : S (toLex (a, c a T)) = T.val := by
    refine Subset.antisymm (iUnion₂_subset fun U hu ↦ ?_) ?_
    · exact ((c a).injective hu) ▸ Subset.rfl
    · exact subset_iUnion₂ (s := fun (U : {T | Reaches a T}) (_ : c a U = c a T) ↦ U.val)
        T rfl
  refine ⟨S, fun x ↦ ?_, fun A ha ↦ ?_⟩
  · by_cases h : ∃ T, c (col x) T = (ofLex x).2
    · obtain ⟨T, ht⟩ := h
      have hs := he _ T
      rw [ht] at hs
      exact Or.inr (hs.symm ▸ T.property)
    · refine Or.inl (eq_empty_of_forall_notMem fun y hy ↦ ?_)
      obtain ⟨T, ht, -⟩ := mem_iUnion₂.mp hy
      exact h ⟨T, ht⟩
  · obtain ⟨a, T, ht, hr⟩ := exists_reaches ha
    let U : {T | Reaches a T} := ⟨T, hr⟩
    refine ⟨toLex (a, c a U), ?_⟩
    rw [he]
    exact ⟨ht, hr.2.1, hc a U⟩

end TopologyByExample.OpenProblems.Resolved.LongRanked

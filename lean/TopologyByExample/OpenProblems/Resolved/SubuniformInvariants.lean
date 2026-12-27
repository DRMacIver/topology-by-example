/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SubuniformThree

/-!
# The invariants of the algebras of subsets modulo small sets

If `α < κ` and `β < μ` and the algebra of subsets of `κ` modulo sets of size less than `α` is
isomorphic to the algebra of subsets of `μ` modulo sets of size less than `β`, then `κ = μ` and
`α = β`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Subuniform

variable {α β κ μ : Cardinal.{0}}

theorem mk_compl_Iio (hκ : ℵ₀ ≤ κ) (ζ : κ.ord.ToType) : #((Iio ζ)ᶜ : Set κ.ord.ToType) = κ := by
  refine le_antisymm ((mk_set_le _).trans_eq (mk_ord_toType κ)) (not_lt.1 fun h ↦ ?_)
  have h1 := add_lt_of_lt hκ ((mk_Iio_succ ζ).trans_eq (mk_ord_toType κ)) h
  rw [mk_sum_compl, mk_ord_toType] at h1
  exact h1.false

/-- If the images of the initial segments of `κ` in a well-order `μ` absorb the initial segments of
`μ` at some stage, then `α` and `κ` have isomorphic algebras. -/
theorem similar_of_absorbing (hκ : ℵ₀ ≤ κ) (hβκ : β ≤ κ)
    {R : Set κ.ord.ToType → Set μ.ord.ToType → Prop} (hR : IsIso β α R) {ζ : κ.ord.ToType}
    {T : Set μ.ord.ToType} (hT : R (Iio ζ) T)
    (h : ∀ ξ, #(Iio ξ \ T : Set μ.ord.ToType) < α) : Similar κ β α α := by
  have h1 : #(Tᶜ : Set μ.ord.ToType) ≤ α := mk_le_of_segments fun d _ ↦ by
    rw [inter_comm, ← Set.sdiff_eq]
    exact h d
  have h2 := hR.compl hT
  have h3 : α ≤ #(Tᶜ : Set μ.ord.ToType) := not_lt.1 fun h4 ↦
    absurd ((hR.small h2).2 h4) (not_lt.2 (hβκ.trans_eq (mk_compl_Iio hκ ζ).symm))
  have h4 := hR.similar h2
  rwa [mk_compl_Iio hκ, le_antisymm h1 h3] at h4

/-- The cardinal `κ > α` is determined by `α` and the algebra. -/
theorem not_similar_of_lt (hα : ℵ₀ ≤ α) (κ : Cardinal.{0}) :
    ∀ μ, α < κ → κ < μ → ¬ Similar κ α μ α := by
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
  intro μ hακ hκμ h
  have hκ : ℵ₀ ≤ κ := hα.trans hακ.le
  have hi : ¬ Similar (Order.succ κ) α α α := by
    intro h1
    have h2 (ν : Cardinal.{0}) (hαν : α ≤ ν) (hν : ν ≤ Order.succ κ) : Similar ν α α α := by
      obtain ⟨κ', h3, h4, h5⟩ := h1.exists_le hν hαν
      rwa [le_antisymm h3 h4] at h5
    exact not_three hα (h2 _ (Order.le_succ α) (Order.succ_le_succ hακ.le))
      (h2 _ ((Order.le_succ α).trans (Order.le_succ _))
        (Order.succ_le_succ (Order.succ_le_of_lt hακ)))
  have hii : Similar (Order.succ κ) α κ α := by
    obtain ⟨κ', h3, h4, h5⟩ := h.symm.exists_le (Order.succ_le_of_lt hκμ)
      (hακ.le.trans (Order.le_succ κ))
    rcases h4.eq_or_lt with rfl | h4
    · exact absurd h5 hi
    rcases h3.eq_or_lt with rfl | h3
    · exact h5
    · exact absurd h5.symm (ih κ' h3 _ h4 (h3.trans (Order.lt_succ κ)))
  obtain ⟨R, hR⟩ := hii.exists_isIso hα hα (mk_ord_toType _) (mk_ord_toType _)
  have hsucc : ℵ₀ ≤ Order.succ κ := hκ.trans (Order.le_succ κ)
  have hreg : (#(Order.succ κ).ord.ToType).IsRegular := by
    rw [mk_ord_toType]
    exact isRegular_succ hκ
  choose T hT using fun ζ : (Order.succ κ).ord.ToType ↦ hR.exists_right (Iio ζ)
  have hiii (ξ : κ.ord.ToType) : ∃ ζ, #(Iio ξ \ T ζ : Set κ.ord.ToType) < α := by
    obtain ⟨Y, hY⟩ := hR.exists_left (Iio ξ)
    have hξ : #(Iio ξ) < κ := (mk_Iio_succ ξ).trans_eq (mk_ord_toType κ)
    have h1 : #Y ≤ κ := by
      by_contra! hcon
      have h2 : #Y = Order.succ κ := le_antisymm ((mk_set_le Y).trans_eq (mk_ord_toType _))
        (Order.succ_le_of_lt hcon)
      have h3 := hR.similar hY
      rw [h2] at h3
      have h4 : α ≤ #(Iio ξ) := not_lt.1 fun h5 ↦
        absurd (((hR.small hY).2 h5).trans (hακ.trans hcon)) (lt_irrefl _)
      rcases h4.eq_or_lt with h4 | h4
      · exact hi (h4 ▸ h3)
      · exact ih _ hξ _ h4 (hξ.trans (Order.lt_succ κ)) h3.symm
    obtain ⟨ζ, hζ⟩ := exists_bound hreg mk_Iio_succ (S := Y)
      (h1.trans_lt ((Order.lt_succ κ).trans_eq (mk_ord_toType _).symm))
    refine ⟨ζ, (hR.small_diff hY (hT ζ)).1 ?_⟩
    rw [sdiff_eq_empty.2 hζ]
    simpa using aleph0_pos.trans_le hα
  choose z hz using hiii
  obtain ⟨ζ, hζ⟩ := exists_bound hreg mk_Iio_succ (S := range z)
    (mk_range_le.trans_lt (by
      rw [mk_ord_toType, mk_ord_toType]
      exact Order.lt_succ κ))
  refine hi (similar_of_absorbing hsucc (hακ.le.trans (Order.le_succ κ)) hR (hT ζ) fun ξ ↦ ?_)
  have h1 : #(T (z ξ) \ T ζ : Set κ.ord.ToType) < α := by
    refine (hR.small_diff (hT _) (hT ζ)).1 ?_
    rw [sdiff_eq_empty.2 (Iio_subset_Iio (hζ ⟨ξ, rfl⟩).le)]
    simpa using aleph0_pos.trans_le hα
  refine (mk_le_mk_of_subset ?_).trans_lt (mk_union_lt hα (hz ξ) h1)
  rintro x ⟨hx, hxT⟩
  by_cases h2 : x ∈ T (z ξ)
  · exact Or.inr ⟨h2, hxT⟩
  · exact Or.inl ⟨hx, h2⟩

/-- The algebra of `(β⁺, β)` is not isomorphic to an algebra of `(l, α)` with `β < α ≤ l`. -/
theorem not_similar_succ_of_le (hβ : ℵ₀ ≤ β) (hβα : β < α) (l : Cardinal.{0}) :
    α ≤ l → ¬ Similar (Order.succ β) β l α := by
  induction l using WellFoundedLT.induction with
  | ind l ih =>
  intro hαl h
  have hα : ℵ₀ ≤ α := hβ.trans hβα.le
  rcases hαl.eq_or_lt with rfl | hαl
  · exact not_similar_succ hβ hβα h
  have hsucc : ℵ₀ ≤ Order.succ β := hβ.trans (Order.le_succ β)
  obtain ⟨R, hR⟩ := h.exists_isIso hβ hα (mk_ord_toType _) (mk_ord_toType _)
  have hreg : (#(Order.succ β).ord.ToType).IsRegular := by
    rw [mk_ord_toType]
    exact isRegular_succ hβ
  have hiv {Y : Set l.ord.ToType} {Y' : Set (Order.succ β).ord.ToType} (hY : R Y' Y)
      (hYl : #Y < l) : #Y' ≤ β := by
    by_contra! hcon
    have h2 : #Y' = Order.succ β := le_antisymm ((mk_set_le Y').trans_eq (mk_ord_toType _))
      (Order.succ_le_of_lt hcon)
    have h3 := hR.similar hY
    rw [h2] at h3
    exact ih _ hYl (not_lt.1 fun h5 ↦ absurd (((hR.small hY).2 h5).trans hcon) (lt_irrefl _)) h3
  by_cases hl : Order.succ (Order.succ α) < l
  · -- three subsets of `l` correspond to sets of size `β`
    have h1 (ν : Cardinal.{0}) (hαν : α ≤ ν) (hν : ν < l) : Similar ν α β β := by
      obtain ⟨Y, hY⟩ := Cardinal.le_mk_iff_exists_set.1 (hν.le.trans_eq (mk_ord_toType l).symm)
      obtain ⟨Y', hY'⟩ := hR.exists_left Y
      have h2 := hiv hY' (hY.trans_lt hν)
      have h3 : β ≤ #Y' := not_lt.1 fun h4 ↦
        not_lt.2 (hαν.trans_eq hY.symm) ((hR.small hY').1 h4)
      have h4 := (hR.similar hY').symm
      rwa [hY, le_antisymm h2 h3] at h4
    have h2 := (h1 α le_rfl hαl).symm
    have h3 : Order.succ α < l := (Order.lt_succ _).trans hl
    exact not_three hα ((h1 _ (Order.le_succ α) h3).trans hα hβ hα h2)
      ((h1 _ ((Order.le_succ α).trans (Order.le_succ _)) hl).trans hα hβ hα h2)
  · -- `l` is regular
    have hlreg : (#l.ord.ToType).IsRegular := by
      rw [mk_ord_toType]
      have h1 := not_lt.1 hl
      rcases h1.eq_or_lt with rfl | h1
      · exact isRegular_succ (hα.trans (Order.le_succ α))
      · rw [le_antisymm (Order.lt_succ_iff.1 h1) (Order.succ_le_of_lt hαl)]
        exact isRegular_succ hα
    choose T hT using fun ζ : (Order.succ β).ord.ToType ↦ hR.exists_right (Iio ζ)
    have hiii (ξ : l.ord.ToType) : ∃ ζ, #(Iio ξ \ T ζ : Set l.ord.ToType) < α := by
      obtain ⟨Y, hY⟩ := hR.exists_left (Iio ξ)
      have h1 := hiv hY ((mk_Iio_succ ξ).trans_eq (mk_ord_toType l))
      obtain ⟨ζ, hζ⟩ := exists_bound hreg mk_Iio_succ (S := Y)
        (h1.trans_lt ((Order.lt_succ β).trans_eq (mk_ord_toType _).symm))
      refine ⟨ζ, (hR.small_diff hY (hT ζ)).1 ?_⟩
      rw [sdiff_eq_empty.2 hζ]
      simpa using aleph0_pos.trans_le hβ
    by_cases hgood : ∃ ζ, ∀ ξ, #(Iio ξ \ T ζ : Set l.ord.ToType) < α
    · obtain ⟨ζ, hζ⟩ := hgood
      exact not_similar_succ hβ hβα
        (similar_of_absorbing hsucc (Order.le_succ β) hR (hT ζ) hζ)
    · push Not at hgood
      choose x hx using hgood
      obtain ⟨ξ, hξ⟩ := exists_bound hlreg mk_Iio_succ (S := range x)
        (mk_range_le.trans_lt (by
          rw [mk_ord_toType, mk_ord_toType]
          exact (Order.succ_le_of_lt hβα).trans_lt hαl))
      obtain ⟨ζ, hζ⟩ := hiii ξ
      exact absurd (hx ζ) (not_le.2 ((mk_le_mk_of_subset (sdiff_subset_sdiff_left
        (Iio_subset_Iio (hξ ⟨ζ, rfl⟩).le))).trans_lt hζ))

/-- The cardinal `α < κ` is determined by the algebra. -/
theorem not_similar_of_ne (hβ : ℵ₀ ≤ β) (hβα : β < α) (hβκ : β < κ) :
    ¬ Similar κ β μ α := by
  intro h
  obtain ⟨l, -, hl, h1⟩ := h.exists_le (Order.succ_le_of_lt hβκ) (Order.le_succ β)
  exact not_similar_succ_of_le hβ hβα l hl h1

/-- Both cardinals are determined by the algebra. -/
theorem eq_and_eq (hα : ℵ₀ ≤ α) (hβ : ℵ₀ ≤ β) (hακ : α < κ) (hβμ : β < μ)
    (h : Similar κ α μ β) : κ = μ ∧ α = β := by
  rcases lt_trichotomy α β with h1 | rfl | h1
  · exact absurd h (not_similar_of_ne hα h1 hακ)
  · refine ⟨?_, rfl⟩
    rcases lt_trichotomy κ μ with h2 | h2 | h2
    · exact absurd h (not_similar_of_lt hα κ μ hακ h2)
    · exact h2
    · exact absurd h.symm (not_similar_of_lt hα μ κ hβμ h2)
  · exact absurd h.symm (not_similar_of_ne hβ h1 hβμ)

end TopologyByExample.OpenProblems.Resolved.Subuniform

end

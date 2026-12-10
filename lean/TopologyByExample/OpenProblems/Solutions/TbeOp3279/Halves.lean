/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp3279.Double

/-!
# The ordered transversals of a real subgroup

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3279

open Set Filter Topology

noncomputable section

variable {G : AddSubgroup ℝ}

/-- The points on the smaller side of their orbit. -/
@[expose] def lower (f : G ≃ₜ G) : Set G := {x | x.val < (f x).val}

/-- The points on the larger side of their orbit. -/
@[expose] def upper (f : G ≃ₜ G) : Set G := {x | (f x).val < x.val}

/-- The positive half of the subgroup. -/
@[expose] def positive (G : AddSubgroup ℝ) : Set G := Subtype.val ⁻¹' Ioi (0 : ℝ)

/-- Negation exchanges the positive and negative halves. -/
theorem positive_half (G : AddSubgroup ℝ) : Half (Homeomorph.neg G) (positive G) := by
  refine ⟨isOpen_Ioi.preimage continuous_subtypeVal, lt_irrefl _, ?_⟩
  intro x hx
  have hn : x.val ≠ 0 := fun h ↦ hx (Subtype.ext h)
  change 0 < -x.val ↔ ¬ 0 < x.val
  grind

/-- Both strict comparison sets are open transversals. -/
theorem order_halves (f : G ≃ₜ G) (hi : ∀ x, f (f x) = x) (h0 : f 0 = 0)
    (hu : ∀ x, f x = x → x = 0) : Half f (lower f) ∧ Half f (upper f) := by
  have hc := continuous_subtypeVal.comp f.continuous
  have hn (x : G) (hx : x ≠ 0) : (f x).val ≠ x.val :=
    fun he ↦ hx (hu x (Subtype.ext he))
  constructor
  · refine ⟨isOpen_lt continuous_subtypeVal hc, ?_, ?_⟩
    · change ¬ (0 : ℝ) < (f 0).val
      rw [h0]
      exact lt_irrefl _
    · intro x hx
      change (f x).val < (f (f x)).val ↔ ¬ x.val < (f x).val
      rw [hi]
      grind
  · refine ⟨isOpen_lt hc continuous_subtypeVal, ?_, ?_⟩
    · change ¬ (f 0).val < 0
      rw [h0]
      exact lt_irrefl _
    · intro x hx
      change (f (f x)).val < (f x).val ↔ ¬ (f x).val < x.val
      rw [hi]
      grind

private theorem accumulates {S : Set G} {U : Set ℝ} (hU : Subtype.val ⁻¹' U = S)
    (hd : Dense (G : Set ℝ)) {f : G ≃ₜ G} (hs : Half f S) (h0 : f 0 = 0)
    (ε : ℝ) (hε : 0 < ε) : (U ∩ Ioo (-ε) ε).Nonempty := by
  obtain ⟨δ, hδ, h⟩ := (Metric.continuousAt_iff.mp (f.continuous.continuousAt (x := 0))) ε hε
  obtain ⟨x, hx, hxp, hxs⟩ := hd.exists_between (lt_min hδ hε)
  let z : G := ⟨x, hx⟩
  have hz : z ≠ 0 := fun he ↦ hxp.ne' (congrArg Subtype.val he)
  by_cases hm : z ∈ S
  · refine ⟨x, show z ∈ Subtype.val ⁻¹' U from hU ▸ hm, ?_, hxs.trans_le (min_le_right _ _)⟩
    linarith
  have hf := h (x := z) (show dist z 0 < δ from by
    change |x - 0| < δ
    simpa [abs_of_pos hxp] using hxs.trans_le (min_le_left _ _))
  rw [h0] at hf
  refine ⟨(f z).val, show f z ∈ Subtype.val ⁻¹' U from hU ▸ (hs.exchange z hz).mpr hm, ?_⟩
  change |(f z).val - 0| < ε at hf
  exact abs_lt.mp (by simpa only [sub_zero] using hf)

/-- An involution fixing only the origin on a proper dense subgroup is conjugate to negation. -/
theorem dense_proper_conjugacy (hd : Dense (G : Set ℝ)) {a : ℝ} (ha : a ∉ G)
    (f : G ≃ₜ G) (hi : ∀ x, f (f x) = x) (h0 : f 0 = 0)
    (hu : ∀ x, f x = x → x = 0) : ∃ t : G ≃ₜ G, ∀ x, t (f x) = -(t x) := by
  obtain ⟨hl, hr⟩ := order_halves f hi h0 hu
  obtain ⟨U, hU, hL⟩ := isOpen_induced_iff.mp hl.isOpen
  obtain ⟨V, hV, hR⟩ := isOpen_induced_iff.mp hr.isOpen
  have hc (x : ℝ) (hx : x ∈ G) (h : x ≠ 0) : x ∈ U ∪ V := by
    let z : G := ⟨x, hx⟩
    have hz : f z ≠ z := fun he ↦ h (congrArg Subtype.val (hu z he))
    rcases lt_or_gt_of_ne (fun he ↦ hz (Subtype.ext he)) with h | h
    · exact Or.inr (show z ∈ Subtype.val ⁻¹' V from hR ▸ h)
    · exact Or.inl (show z ∈ Subtype.val ⁻¹' U from hL ▸ h)
  have solve (A B : Set ℝ) (hao : IsOpen A) (hbo : IsOpen B) (hs : Half f (Subtype.val ⁻¹' A))
      (hv : MeasureTheory.volume B ≤ MeasureTheory.volume A)
      (hc' : ∀ x ∈ G, x ≠ 0 → x ∈ A ∪ B) : ∃ t : G ≃ₜ G, ∀ x, t (f x) = -(t x) := by
    obtain ⟨e, he, he'⟩ := matching_positive_half hd ha hao hbo hv hc' hs.zero_notMem
      (accumulates rfl hd hs h0)
    exact conjugate_from_half hs (positive_half G) hi (fun x ↦ neg_neg x) h0 neg_zero e he he'
  rcases le_total (MeasureTheory.volume V) (MeasureTheory.volume U) with h | h
  · exact solve U V hU hV (hL ▸ hl) h hc
  · exact solve V U hV hU (hR ▸ hr) h fun x hx hn ↦ (hc x hx hn).symm

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3279


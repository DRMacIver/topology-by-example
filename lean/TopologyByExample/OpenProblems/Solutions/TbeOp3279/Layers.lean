/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3279.Tail

/-!
# Matching the shrinking layers

Between consecutive windows the two traces have equal length. The outermost pieces can also
be matched. Gluing these maps preserves the whole sequence of windows on both sides.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3279

open Set MeasureTheory Topology
open scoped ENNReal
noncomputable section

private theorem layer_cover {X : Type*} (A : ℕ → Set X) (hm : Antitone A)
    (hem : ∀ x ∈ A 0, ∃ n, x ∉ A n) : (⋃ n, A n \ A (n + 1)) = A 0 := by
  classical
  apply Subset.antisymm (iUnion_subset fun n ↦ sdiff_subset.trans (hm (Nat.zero_le n)))
  intro x hx
  have he := hem x hx
  have hn := Nat.find_spec he
  generalize h : Nat.find he = n at hn
  cases n with
  | zero => exact (hn hx).elim
  | succ n => exact mem_iUnion.mpr ⟨n, not_not.mp (Nat.find_min he (by omega)), hn⟩

private theorem layer_disjoint {X : Type*} (A : ℕ → Set X) (hm : Antitone A) :
    Pairwise (fun n m ↦ Disjoint (A n \ A (n + 1)) (A m \ A (m + 1))) := by
  intro n m h
  apply disjoint_left.mpr
  intro x hx hy
  rcases lt_or_gt_of_ne h with hlt | hlt
  · exact hx.2 (hm hlt hy.1)
  · exact hy.2 (hm hlt hx.1)

private theorem layer_iff {X : Type*} (A : ℕ → Set X) (hm : Antitone A) {x : X} {m : ℕ}
    (hx : x ∈ A m \ A (m + 1)) (n : ℕ) : x ∈ A n ↔ n ≤ m :=
  ⟨fun hn ↦ le_of_not_gt (fun h ↦ hx.2 (hm h hn)), fun h ↦ hm h hx.1⟩

private theorem glue_nested {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (A : ℕ → Set X) (B : ℕ → Set Y) (hm : Antitone A) (hm' : Antitone B)
    (hem : ∀ x ∈ A 0, ∃ n, x ∉ A n) (hem' : ∀ y ∈ B 0, ∃ n, y ∉ B n)
    (ha : ∀ n, IsOpen (A n \ A (n + 1))) (hb : ∀ n, IsOpen (B n \ B (n + 1)))
    (eqv : ∀ n, Nonempty (↥(A n \ A (n + 1)) ≃ₜ ↥(B n \ B (n + 1)))) :
    ∃ e : A 0 ≃ₜ B 0, ∀ (x : A 0) n, x.val ∈ A n ↔ (e x).val ∈ B n := by
  obtain ⟨e, he⟩ := glue_open_parts _ _ ha hb (layer_disjoint A hm) (layer_disjoint B hm')
    (fun n ↦ (eqv n).some) (layer_cover A hm hem) (layer_cover B hm' hem')
  refine ⟨e, fun x n ↦ ?_⟩
  have hx' : x.val ∈ ⋃ n, A n \ A (n + 1) := by rw [layer_cover A hm hem]; exact x.property
  obtain ⟨m, hx⟩ := mem_iUnion.mp hx'
  exact (layer_iff A hm hx n).trans (layer_iff B hm' ((he x m).mp hx) n).symm

private abbrev trace (G : AddSubgroup ℝ) (U : Set ℝ) : Set G := Subtype.val ⁻¹' U

private def outer {G : AddSubgroup ℝ} {U : Set ℝ} (w : CutWindow G U) := U \ Icc w.l w.r

private theorem closed_window_iff {G : AddSubgroup ℝ} {U : Set ℝ} (w : CutWindow G U)
    (x : G) : x.val ∈ Icc w.l w.r ↔ x.val ∈ Ioo w.l w.r := by
  have h₁ : w.l ≠ x.val := fun he ↦ w.left_out (he ▸ x.property)
  have h₂ : x.val ≠ w.r := fun he ↦ w.right_out (he ▸ x.property)
  exact ⟨fun hx ↦ ⟨lt_of_le_of_ne hx.1 h₁, lt_of_le_of_ne hx.2 h₂⟩, fun hx ↦ Ioo_subset_Icc_self hx⟩

private theorem exists_matched_layers {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ))
    {h : ℝ} (hh : h ∉ G) {U V : Set ℝ} (hu : IsOpen U) (hv : IsOpen V)
    (hsize : volume V ≤ volume U) (hcov : ∀ x ∈ G, x ≠ 0 → x ∈ U ∪ V) (h0 : 0 ∉ U)
    (w : ℕ → CutWindow G U) (hne : (outer (w 0)).Nonempty)
    (hm : ∀ n, (w n).l < (w (n + 1)).l ∧ (w (n + 1)).r < (w n).r)
    (hsmall : ∀ ε > (0 : ℝ), ∃ n, -ε < (w n).l ∧ (w n).r < ε) :
    ∃ e : (trace G U) ≃ₜ (trace G (Ioi 0)), ∀ (x : trace G U) n,
      x.val.val ∈ Ioo (w n).l (w n).r ↔ (e x).val.val < (w n).mass := by
  classical
  let A : ℕ → Set G
    | 0 => trace G U
    | n + 1 => trace G (U ∩ Ioo (w n).l (w n).r)
  let B : ℕ → Set G
    | 0 => trace G (Ioi 0)
    | n + 1 => trace G (Ioo 0 (w n).mass)
  have ma : Antitone A := antitone_nat_of_succ_le (f := A) fun n ↦ by
    cases n with
    | zero => exact preimage_mono inter_subset_left
    | succ n =>
        exact preimage_mono (inter_subset_inter_right U (Ioo_subset_Ioo (hm n).1.le (hm n).2.le))
  have mb : Antitone B := antitone_nat_of_succ_le (f := B) fun n ↦ by
    cases n with
    | zero => exact preimage_mono Ioo_subset_Ioi_self
    | succ n =>
        exact preimage_mono (Ioo_subset_Ioo le_rfl (CutWindow.mass_mono (hm n).1.le (hm n).2.le))
  have emA (x : G) (hx : x ∈ A 0) : ∃ n, x ∉ A n := by
    have hne : x.val ≠ 0 := fun he ↦ h0 (he ▸ hx)
    obtain ⟨n, hl, hr⟩ := hsmall |x.val| (abs_pos.mpr hne)
    refine ⟨n + 1, fun hh ↦ ?_⟩
    have hm := hh.2
    rcases lt_or_gt_of_ne hne with h | h
    · rw [abs_of_neg h] at hl
      linarith [hm.1]
    · rw [abs_of_pos h] at hr
      linarith [hm.2]
  have emB (x : G) (hx : x ∈ B 0) : ∃ n, x ∉ B n := by
    change 0 < x.val at hx
    obtain ⟨n, hl, hr⟩ := hsmall (x.val / 2) (by positivity)
    exact ⟨n + 1, fun hm ↦ (by linarith [hm.2, (w n).mass_le_width] : False)⟩
  have ha0 : A 0 \ A 1 = trace G (outer (w 0)) := by
    ext x
    change (x.val ∈ U ∧ x.val ∉ U ∩ Ioo _ _) ↔ x.val ∈ U ∧ x.val ∉ Icc _ _
    rw [closed_window_iff]
    simp only [mem_inter_iff]
    tauto
  have has (n : ℕ) : A (n + 1) \ A (n + 2) = trace G ((w n).shell (w (n + 1))) := by
    ext x
    change (x.val ∈ U ∩ Ioo _ _ ∧ x.val ∉ U ∩ Ioo _ _) ↔
      (x.val ∈ U ∩ Ioo _ _ ∧ x.val ∉ Icc _ _)
    rw [closed_window_iff]
    simp only [mem_inter_iff]
    tauto
  have hb0 : B 0 \ B 1 = trace G (Ioi (w 0).mass) := by
    ext x
    have hne : (w 0).mass ≠ x.val := fun he ↦ (w 0).mass_out (show (w 0).mass ∈ G from
      he.symm ▸ x.property)
    change (0 < x.val ∧ ¬ (0 < x.val ∧ x.val < _)) ↔ _
    change _ ↔ (w 0).mass < x.val
    grind [CutWindow.mass_pos]
  have hbs (n : ℕ) : B (n + 1) \ B (n + 2) = trace G (Ioo (w (n + 1)).mass (w n).mass) := by
    ext x
    have hne : (w (n + 1)).mass ≠ x.val := fun he ↦ (w (n + 1)).mass_out
      (show (w (n + 1)).mass ∈ G from he.symm ▸ x.property)
    change (_ ∧ ¬ (_ ∧ x.val < (w (n + 1)).mass)) ↔ (w (n + 1)).mass < x.val ∧ _
    change (0 < x.val ∧ x.val < (w n).mass) ∧ ¬ _ ↔ _
    grind [CutWindow.mass_pos]
  obtain ⟨T, hTo, hTi, hTG, hTvol⟩ := exists_tail_representative hd hu hv hsize hcov (w 0) hne
  have hT : trace G T = trace G (Ioi (w 0).mass) :=
    Subset.antisymm (preimage_mono hTi) (fun x hx ↦ hTG _ x.property hx)
  have hAo (n : ℕ) : IsOpen (A n \ A (n + 1)) := by
    cases n with
    | zero => rw [ha0]; exact (hu.sdiff isClosed_Icc).preimage continuous_subtypeVal
    | succ n =>
      rw [has]
      exact ((hu.inter isOpen_Ioo).sdiff isClosed_Icc).preimage continuous_subtypeVal
  have hBo (n : ℕ) : IsOpen (B n \ B (n + 1)) := by
    cases n with
    | zero => rw [hb0]; exact isOpen_Ioi.preimage continuous_subtypeVal
    | succ n => rw [hbs]; exact isOpen_Ioo.preimage continuous_subtypeVal
  have equiv (n : ℕ) : Nonempty (↥(A n \ A (n + 1)) ≃ₜ ↥(B n \ B (n + 1))) := by
    cases n with
    | zero =>
      rw [ha0, hb0, ← hT]
      exact homeomorphic_traces_of_volume_eq hd hh (hu.sdiff isClosed_Icc) hTo hTvol.symm
    | succ n =>
      rw [has, hbs]
      exact homeomorphic_traces_of_volume_eq hd hh ((hu.inter isOpen_Ioo).sdiff isClosed_Icc)
        isOpen_Ioo (CutWindow.volume_shell hu (hm n).1.le (hm n).2.le)
  obtain ⟨e, he⟩ := glue_nested A B ma mb emA emB hAo hBo equiv
  refine ⟨e, fun x n ↦ ?_⟩
  have h := he x (n + 1)
  simpa only [A, B, trace, mem_preimage, mem_inter_iff, mem_Ioo, true_and,
    show x.val.val ∈ U from x.property,
    show 0 < (e x).val.val from (e x).property] using h


/-- A map between subspaces of a subgroup respects the distinguished end at zero. -/
@[expose] def NearZero {G : AddSubgroup ℝ} {S T : Set G} (f : S → T) : Prop :=
  ∀ ε > (0 : ℝ), ∃ δ > (0 : ℝ), ∀ x : S, |x.val.val| < δ → |(f x).val.val| < ε

/-- The larger of the two open representatives gives a transversal homeomorphic to the positive
half of the subgroup, with both directions respecting the distinguished end at zero. -/
theorem matching_positive_half {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ))
    {h : ℝ} (hh : h ∉ G) {U V : Set ℝ} (hu : IsOpen U) (hv : IsOpen V)
    (hsize : volume V ≤ volume U) (hcov : ∀ x ∈ G, x ≠ 0 → x ∈ U ∪ V) (h0 : 0 ∉ U)
    (hacc : ∀ ε > (0 : ℝ), (U ∩ Ioo (-ε) ε).Nonempty) :
    ∃ e : (Subtype.val ⁻¹' U : Set G) ≃ₜ (Subtype.val ⁻¹' Ioi (0 : ℝ) : Set G),
      NearZero e ∧ NearZero e.symm := by
  obtain ⟨x, hx, _⟩ := hacc 1 one_pos
  have hx' : x ≠ 0 := fun h ↦ h0 (h ▸ hx)
  obtain ⟨w, hw0, hm, hs⟩ := exists_shrinking_windows hd hh hu h0 hacc (abs_pos.mpr hx')
  have hne : (outer (w 0)).Nonempty := by
    refine ⟨x, hx, fun h ↦ ?_⟩
    rcases lt_or_gt_of_ne hx' with h' | h'
    · rw [abs_of_neg h'] at hw0
      linarith [hw0.1, h.1]
    · rw [abs_of_pos h'] at hw0
      linarith [hw0.2, h.2]
  obtain ⟨e, he⟩ := exists_matched_layers hd hh hu hv hsize hcov h0 w hne hm hs
  refine ⟨e, ?_, ?_⟩
  · intro ε hε
    obtain ⟨n, hl, hr⟩ := hs (ε / 2) (by positivity)
    refine ⟨min (-(w n).l) (w n).r, lt_min (neg_pos.mpr (w n).neg) (w n).pos, ?_⟩
    intro z hz
    obtain ⟨h₁, h₂⟩ := abs_lt.mp hz
    have hk := (he z n).mp (show z.val.val ∈ Ioo (w n).l (w n).r from
      ⟨by linarith [min_le_left (-(w n).l) (w n).r], h₂.trans_le (min_le_right _ _)⟩)
    rw [abs_of_pos (show 0 < (e z).val.val from (e z).property)]
    linarith [(w n).mass_le_width]
  · intro ε hε
    obtain ⟨n, hl, hr⟩ := hs ε hε
    refine ⟨(w n).mass, (w n).mass_pos, fun y hy ↦ ?_⟩
    have hk := (he (e.symm y) n).mpr (by
      rw [e.apply_symm_apply]
      exact (le_abs_self y.val.val).trans_lt hy)
    exact abs_lt.mpr ⟨hl.trans hk.1, hk.2.trans hr⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3279


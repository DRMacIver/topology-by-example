/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3279.Packing
public import Mathlib.MeasureTheory.Measure.Real

/-!
# Shrinking intervals with admissible cuts

Choose both endpoints outside the subgroup. One endpoint can move through an open interval
inside the transversal, so the amount of transversal inside the window can also avoid the group.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3279

open Set MeasureTheory Topology
open scoped ENNReal
noncomputable section

/-- Length of the part of a real set between two cuts. -/
@[expose] def windowMass (U : Set ℝ) (l r : ℝ) := volume.real (U ∩ Ioc l r)

private theorem mass_split {U : Set ℝ} (ho : IsOpen U) {l m r : ℝ} (hl : l ≤ m) (hr : m ≤ r) :
    windowMass U l r = windowMass U l m + windowMass U m r := by
  simp only [windowMass, ← Ioc_union_Ioc_eq_Ioc hl hr, inter_union_distrib_left]
  apply measureReal_union
  · exact (Ioc_disjoint_Ioc_of_le le_rfl).mono inter_subset_right inter_subset_right
  · exact ho.measurableSet.inter measurableSet_Ioc
  · exact (measure_mono inter_subset_right).trans_lt (measure_Ioc_lt_top (μ := volume)) |>.ne
  · exact (measure_mono inter_subset_right).trans_lt (measure_Ioc_lt_top (μ := volume)) |>.ne

private theorem coset_between {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ))
    (h : ℝ) {a b : ℝ} (hab : a < b) : ∃ x ∈ Ioo a b, x - h ∈ G := by
  obtain ⟨c, hc, hl, hr⟩ := hd.exists_between (sub_lt_sub_right hab h)
  exact ⟨c + h, ⟨by linarith, by linarith⟩, by simpa using hc⟩

private theorem two_cuts {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ)) {h : ℝ} (hh : h ∉ G)
    {a b : ℝ} (hab : a < b) :
    ∃ c d, a < c ∧ c < d ∧ d < b ∧ c ∉ G ∧ d ∉ G ∧ d - c ∉ G := by
  obtain ⟨m, hm, hm'⟩ := exists_between hab
  obtain ⟨c, hc, hc'⟩ := coset_between hd h hm
  obtain ⟨d, hd₁, hd₂⟩ := coset_between hd (h / 2) hm'
  have half : h / 2 ∉ G := fun hmem ↦ hh (by
    convert G.add_mem hmem hmem using 1; ring)
  refine ⟨c, d, hc.1, hc.2.trans hd₁.1, hd₁.2, ?_, ?_, ?_⟩
  · intro hm
    exact hh (by simpa using G.sub_mem hm hc')
  · intro hm
    exact half (by simpa using G.sub_mem hm hd₂)
  · intro hm
    apply half
    convert G.sub_mem (G.sub_mem hd₂ hc') hm using 1; ring

/-- A bounded interval about zero whose endpoints and enclosed length avoid the subgroup. -/
structure CutWindow (G : AddSubgroup ℝ) (U : Set ℝ) where
  /-- Left endpoint. -/
  l : ℝ
  /-- Right endpoint. -/
  r : ℝ
  /-- The left endpoint is negative. -/
  neg : l < 0
  /-- The right endpoint is positive. -/
  pos : 0 < r
  /-- The left boundary misses the subgroup. -/
  left_out : l ∉ G
  /-- The right boundary misses the subgroup. -/
  right_out : r ∉ G
  /-- The corresponding cut on the positive half also misses the subgroup. -/
  mass_out : windowMass U l r ∉ G

private theorem mass_full {U : Set ℝ} {c d : ℝ} (hc : c ≤ d) (h : Ioc c d ⊆ U) :
    windowMass U c d = d - c := by
  rw [windowMass, inter_eq_right.mpr h, Real.volume_real_Ioc_of_le hc]

/-- Every sufficiently small neighborhood that meets the transversal contains a cut window. -/
theorem exists_cutWindow {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ)) {h : ℝ} (hh : h ∉ G)
    {U : Set ℝ} (ho : IsOpen U) (h0 : 0 ∉ U) {ε : ℝ} (hε : 0 < ε)
    (hne : (U ∩ Ioo (-ε) ε).Nonempty) :
    ∃ w : CutWindow G U, -ε < w.l ∧ w.r < ε := by
  obtain ⟨x, hxu, hxl, hxr⟩ := hne
  rcases lt_or_gt_of_ne (show x ≠ 0 from fun he ↦ h0 (he ▸ hxu)) with hx | hx
  · have ho' := (ho.inter (isOpen_Ioo (a := -ε) (b := 0))).mem_nhds ⟨hxu, hxl, hx⟩
    obtain ⟨a, b, hxab, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp ho'
    obtain ⟨c, d, ha, hcd, hb, hcG, hdG, hdiff⟩ := two_cuts hd hh (hxab.1.trans hxab.2)
    have hc := hsub (show c ∈ Ioo a b from ⟨ha, hcd.trans hb⟩)
    have hd' := hsub (show d ∈ Ioo a b from ⟨ha.trans hcd, hb⟩)
    obtain ⟨r, _, hr, hrs, hsr, hrG, _, _⟩ := two_cuts hd hh hε
    have he := mass_split ho hcd.le (hd'.2.2.trans hr).le
    rw [mass_full hcd.le (fun z hz ↦ (hsub ⟨ha.trans hz.1, hz.2.trans_lt hb⟩).1)] at he
    by_cases hm : windowMass U d r ∈ G
    · refine ⟨⟨c, r, hc.2.2, hr, hcG, hrG, fun hmem ↦ hdiff ?_⟩, hc.2.1, hrs.trans hsr⟩
      simpa [he] using G.sub_mem hmem hm
    · exact ⟨⟨d, r, hd'.2.2, hr, hdG, hrG, hm⟩, hd'.2.1, hrs.trans hsr⟩
  · have ho' := (ho.inter (isOpen_Ioo (a := 0) (b := ε))).mem_nhds ⟨hxu, hx, hxr⟩
    obtain ⟨a, b, hxab, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp ho'
    obtain ⟨c, d, ha, hcd, hb, hcG, hdG, hdiff⟩ := two_cuts hd hh (hxab.1.trans hxab.2)
    have hc := hsub (show c ∈ Ioo a b from ⟨ha, hcd.trans hb⟩)
    have hd' := hsub (show d ∈ Ioo a b from ⟨ha.trans hcd, hb⟩)
    obtain ⟨l, _, hel, hlm, hm0, hlG, _, _⟩ := two_cuts hd hh (neg_lt_zero.mpr hε)
    have he := mass_split ho ((hlm.trans hm0).trans hc.2.1).le hcd.le
    rw [mass_full hcd.le (fun z hz ↦ (hsub ⟨ha.trans hz.1, hz.2.trans_lt hb⟩).1)] at he
    by_cases hm : windowMass U l c ∈ G
    · refine ⟨⟨l, d, hlm.trans hm0, hd'.2.1, hlG, hdG, fun hmem ↦ hdiff ?_⟩, hel, hd'.2.2⟩
      simpa [he] using G.sub_mem hmem hm
    · exact ⟨⟨l, c, hlm.trans hm0, hc.2.1, hlG, hcG, hm⟩, hel, hc.2.2⟩


namespace CutWindow

variable {G : AddSubgroup ℝ} {U : Set ℝ}

/-- The length cut on the positive half corresponding to this interval. -/
@[expose] def mass (w : CutWindow G U) : ℝ := windowMass U w.l w.r

/-- Each target cut is strictly positive. -/
theorem mass_pos (w : CutWindow G U) : 0 < w.mass :=
  lt_of_le_of_ne measureReal_nonneg fun he ↦ w.mass_out (show w.mass ∈ G from he ▸ G.zero_mem)

/-- The enclosed length is bounded by the width of the window. -/
theorem mass_le_width (w : CutWindow G U) : w.mass ≤ w.r - w.l :=
  (measureReal_mono inter_subset_right measure_Ioc_lt_top.ne).trans_eq
    (Real.volume_real_Ioc_of_le (w.neg.trans w.pos).le)

/-- Nested windows have ordered target cuts. -/
theorem mass_mono {v w : CutWindow G U} (hl : w.l ≤ v.l) (hr : v.r ≤ w.r) :
    v.mass ≤ w.mass :=
  measureReal_mono (inter_subset_inter_right U (Ioc_subset_Ioc hl hr))
    ((measure_mono inter_subset_right).trans_lt measure_Ioc_lt_top).ne

/-- Open annulus between two windows, within the open transversal. -/
@[expose] def shell (w v : CutWindow G U) : Set ℝ := (U ∩ Ioo w.l w.r) \ Icc v.l v.r

/-- The shell length equals the length of the matching positive interval. -/
theorem volume_shell (ho : IsOpen U) {w v : CutWindow G U} (hl : w.l ≤ v.l) (hr : v.r ≤ w.r) :
    volume (w.shell v) = volume (Ioo v.mass w.mass) := by
  have ha : U ∩ Ioc v.l v.r ⊆ U ∩ Ioc w.l w.r := inter_subset_inter_right U (Ioc_subset_Ioc hl hr)
  have hb : volume (U ∩ Ioc w.l w.r) ≠ ∞ :=
    ((measure_mono inter_subset_right).trans_lt measure_Ioc_lt_top).ne
  have hae : w.shell v =ᵐ[volume] ((U ∩ Ioc w.l w.r) \ (U ∩ Ioc v.l v.r)) := by
    filter_upwards [Ioo_ae_eq_Ioc (μ := volume) (a := w.l) (b := w.r),
      Ioo_ae_eq_Icc (μ := volume) (a := v.l) (b := v.r),
      Ioo_ae_eq_Ioc (μ := volume) (a := v.l) (b := v.r)] with x h₁ h₂ h₃
    change (x ∈ U ∧ x ∈ Ioo w.l w.r) ∧ x ∉ Icc v.l v.r ↔
      (x ∈ U ∧ x ∈ Ioc w.l w.r) ∧ x ∉ U ∩ Ioc v.l v.r
    simp only [mem_inter_iff, h₁, ← h₂, ← h₃]
    tauto
  rw [measure_congr hae, ← ofReal_measureReal
    ((measure_mono sdiff_subset).trans_lt hb.lt_top).ne,
    measureReal_sdiff ha (ho.measurableSet.inter measurableSet_Ioc) hb, Real.volume_Ioo]
  rfl

end CutWindow

/-- A strictly nested sequence of windows shrinking to zero, starting inside any prescribed
interval about zero. -/
theorem exists_shrinking_windows {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ)) {h : ℝ}
    (hh : h ∉ G) {U : Set ℝ} (ho : IsOpen U) (h0 : 0 ∉ U)
    (hacc : ∀ ε > (0 : ℝ), (U ∩ Ioo (-ε) ε).Nonempty) {δ : ℝ} (hδ : 0 < δ) :
    ∃ w : ℕ → CutWindow G U,
      (-δ < (w 0).l ∧ (w 0).r < δ) ∧
      (∀ n, (w n).l < (w (n + 1)).l ∧ (w (n + 1)).r < (w n).r) ∧
      ∀ ε > (0 : ℝ), ∃ n, -ε < (w n).l ∧ (w n).r < ε := by
  have aux (ε : ℝ) (he : 0 < ε) := exists_cutWindow hd hh ho h0 he (hacc ε he)
  let rad (n : ℕ) (v : CutWindow G U) := min (min (-v.l) v.r) (1 / (n + 1 : ℝ))
  have hrad n (v : CutWindow G U) : 0 < rad n v :=
    lt_min (lt_min (neg_pos.mpr v.neg) v.pos) (by positivity)
  let w : ℕ → CutWindow G U :=
    Nat.rec (aux δ hδ).choose fun n v ↦ (aux (rad n v) (hrad n v)).choose
  have hnext n : -rad n (w n) < (w (n + 1)).l ∧ (w (n + 1)).r < rad n (w n) :=
    (aux _ (hrad n (w n))).choose_spec
  refine ⟨w, (aux δ hδ).choose_spec, ?_, ?_⟩
  · intro n
    have hl : rad n (w n) ≤ -(w n).l := (min_le_left _ _).trans (min_le_left _ _)
    have hr : rad n (w n) ≤ (w n).r := (min_le_left _ _).trans (min_le_right _ _)
    constructor <;> linarith [(hnext n).1, (hnext n).2]
  · intro ε he
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
    have hle : rad n (w n) ≤ 1 / (n + 1 : ℝ) := min_le_right _ _
    refine ⟨n + 1, ?_, ?_⟩ <;> linarith [(hnext n).1, (hnext n).2]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3279


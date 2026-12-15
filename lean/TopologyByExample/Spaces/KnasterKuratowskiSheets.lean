/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Theorems.EngelkingIntegration

/-!
# Rationally tilted sheets of the Knaster–Kuratowski fan

Let `F ⊆ ℝ²` be the Knaster–Kuratowski fan with apex `p`. For each rational `q` let the sheet
`F_q ⊆ ℝ² × ℝ` be the graph over `F` of `z ↦ q · |z - p|`, and let `S` be the union of the sheets.
All sheets are connected and contain `(p, 0)`, so `S` is connected. Off `(p, 0)` the point `(z, h)`
of `S` determines `z` in the punctured fan and the rational slope `h / |z - p|`, continuously;
both sets are totally disconnected, so `(p, 0)` is a dispersion point of `S`, which is therefore
biconnected. Every sheet is closed in `S` and has empty interior, since changing the slope moves
a point by an arbitrarily small amount; hence `S` is a countable union of closed nowhere dense
sets and is not a Baire space. Finally `S` is a second countable metric space, hence Lindelöf
and Tychonoff, hence realcompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample.KnasterKuratowskiSheets

open TopologyByExample.KnasterKuratowski

/-- The point of the sheet of slope `q` over a point `z` of the fan. -/
def sheetPt (z : KnasterKuratowskiFan) (q : ℚ) : (ℝ × ℝ) × ℝ :=
  (z.val, (q : ℝ) * dist z.val apex)

/-- The union of the rationally tilted sheets over the fan. -/
def sheets : Set ((ℝ × ℝ) × ℝ) := range fun zq : KnasterKuratowskiFan × ℚ ↦ sheetPt zq.1 zq.2

/-- The space of the sheets. -/
abbrev Sheets : Type := sheets

/-- The common point `(p, 0)` of all sheets. -/
def base : Sheets := ⟨sheetPt apexPt 0, ⟨(apexPt, 0), rfl⟩⟩

/-- Over the apex every sheet passes through `(p, 0)`. -/
theorem sheetPt_apexPt (q : ℚ) : sheetPt apexPt q = base.val := by
  simp [sheetPt, base, apexPt]

/-- The fan without its apex is totally disconnected, as a subset of the plane. -/
theorem isTotallyDisconnected_puncturedFan : IsTotallyDisconnected puncturedFan :=
  totallyDisconnectedSpace_subtype_iff.1 PuncturedKnasterKuratowskiFan.totallyDisconnectedSpace

/-- A preconnected set of reals consisting of rationals has at most one point. -/
theorem subsingleton_of_subset_range_rat {A : Set ℝ} (hA : IsPreconnected A)
    (hQ : A ⊆ range ((↑) : ℚ → ℝ)) : A.Subsingleton := by
  have key : ∀ a ∈ A, ∀ b ∈ A, ¬ a < b := by
    intro a ha b hb hab
    obtain ⟨r, hr, har, hrb⟩ := exists_irrational_btwn hab
    exact hr (hQ (hA.Icc_subset ha hb ⟨har.le, hrb.le⟩))
  intro a ha b hb
  exact le_antisymm (not_lt.1 (key b hb a ha)) (not_lt.1 (key a ha b hb))

/-- Every point of the sheets has a slope: it lies over a point `z` of the fan at height
`q · |z - p|` for a rational `q`. -/
theorem exists_eq (x : Sheets) : ∃ (z : KnasterKuratowskiFan) (q : ℚ), x.val = sheetPt z q := by
  obtain ⟨⟨z, q⟩, h⟩ := x.property
  exact ⟨z, q, h.symm⟩

/-- A point of the sheets other than `(p, 0)` lies over the punctured fan. -/
theorem fst_mem_puncturedFan {x : Sheets} (hx : x ≠ base) : x.val.1 ∈ puncturedFan := by
  obtain ⟨z, q, h⟩ := exists_eq x
  rcases z.property with hz | hz
  · refine absurd (Subtype.ext ?_) hx
    rw [h, ← sheetPt_apexPt q]
    exact congrArg (sheetPt · q) (Subtype.ext hz)
  · rw [h]
    exact hz

/-- A point of the sheets other than `(p, 0)` lies at positive distance from the apex. -/
theorem dist_apex_pos {x : Sheets} (hx : x ≠ base) : 0 < dist x.val.1 apex :=
  _root_.dist_pos.2 fun h ↦ apex_not_mem_puncturedFan (h ▸ fst_mem_puncturedFan hx)

/-- The slope of a point of the sheets other than `(p, 0)` is rational. -/
theorem slope_mem_range {x : Sheets} (hx : x ≠ base) :
    x.val.2 / dist x.val.1 apex ∈ range ((↑) : ℚ → ℝ) := by
  obtain ⟨z, q, h⟩ := exists_eq x
  have hd := dist_apex_pos hx
  rw [h] at hd ⊢
  exact ⟨q, by simp only [sheetPt] at hd ⊢; field_simp⟩

/-- The sheets form a connected set. -/
theorem isPreconnected_sheets : IsPreconnected sheets := by
  have hU : sheets = ⋃ q : ℚ, range fun z : KnasterKuratowskiFan ↦ sheetPt z q := by
    ext x
    simp only [sheets, mem_range, mem_iUnion, Prod.exists]
    exact ⟨fun ⟨z, q, h⟩ ↦ ⟨q, z, h⟩, fun ⟨q, z, h⟩ ↦ ⟨z, q, h⟩⟩
  rw [hU]
  refine isPreconnected_iUnion ⟨base.val, mem_iInter.2 fun q ↦ ⟨apexPt, sheetPt_apexPt q⟩⟩
    fun q ↦ ?_
  have := KnasterKuratowskiFan.preconnectedSpace
  exact isPreconnected_range (by unfold sheetPt; fun_prop)

/-- `(p, 0)` is a dispersion point of the sheets. -/
instance hasDispersionPoint : HasDispersionPoint Sheets where
  toPreconnectedSpace := Subtype.preconnectedSpace isPreconnected_sheets
  exists_point := by
    refine ⟨base, fun T hT hTc ↦ ?_⟩
    have hne : ∀ x ∈ T, x ≠ base := fun x hx ↦ hT hx
    have h1 : ((fun x : Sheets ↦ x.val.1) '' T).Subsingleton :=
      isTotallyDisconnected_puncturedFan _
        (fun _ ⟨x, hx, e⟩ ↦ e ▸ fst_mem_puncturedFan (hne x hx))
        (hTc.image _ (by fun_prop : Continuous fun x : Sheets ↦ x.val.1).continuousOn)
    have hcont : ContinuousOn (fun x : Sheets ↦ x.val.2 / dist x.val.1 apex) T :=
      ((by fun_prop : Continuous fun x : Sheets ↦ x.val.2).continuousOn).div
        ((by fun_prop : Continuous fun x : Sheets ↦ dist x.val.1 apex).continuousOn)
        fun x hx ↦ (dist_apex_pos (hne x hx)).ne'
    have h2 := subsingleton_of_subset_range_rat (hTc.image _ hcont)
      (fun _ ⟨x, hx, e⟩ ↦ e ▸ slope_mem_range (hne x hx))
    intro x hx y hy
    have e1 : x.val.1 = y.val.1 := h1 ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
    have e2 : x.val.2 / dist x.val.1 apex = y.val.2 / dist y.val.1 apex :=
      h2 ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
    rw [e1] at e2
    have hd := (dist_apex_pos (hne y hy)).ne'
    have e3 : x.val.2 = y.val.2 := by
      have := congrArg (· * dist y.val.1 apex) e2
      simpa [div_mul_cancel₀ _ hd] using this
    exact Subtype.ext (Prod.ext e1 e3)

/-- The sheets are biconnected. -/
theorem biconnectedSpace : BiconnectedSpace Sheets := inferInstance

/-- The sheets are realcompact: a second countable metric space is Lindelöf and Tychonoff. -/
theorem realcompactSpace : RealcompactSpace Sheets := realcompactSpace_of_lindelofSpace

/-- The sheet of slope `q`, as a subset of the space. -/
def sheet (q : ℚ) : Set Sheets := {x | x.val.2 = (q : ℝ) * dist x.val.1 apex}

/-- Every sheet is closed. -/
theorem isClosed_sheet (q : ℚ) : IsClosed (sheet q) :=
  isClosed_eq (by fun_prop) (by fun_prop)

/-- The sheets cover the space. -/
theorem iUnion_sheet : ⋃ q, sheet q = univ := by
  refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_
  obtain ⟨z, q, h⟩ := exists_eq x
  exact ⟨q, by simp only [sheet, mem_ofPred_eq, h, sheetPt]⟩

/-- Every sheet has empty interior. -/
theorem interior_sheet (q : ℚ) : interior (sheet q) = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hx)
  have hxq : x.val.2 = (q : ℝ) * dist x.val.1 apex := interior_subset hx
  obtain ⟨z, r, hz⟩ := exists_eq x
  by_cases hb : x = base
  · -- near the apex, use a point of the sheet of slope `q + 1`
    obtain ⟨w, -, hw⟩ := exists_toFan_near_apex baseParam
      (by positivity : (0 : ℝ) < ε / (|(q : ℝ)| + 2))
    have hwne : toFan w ≠ apexPt := fun h ↦ (range_toFan.subset ⟨w, rfl⟩) h
    have hd : 0 < dist (toFan w).val apex :=
      _root_.dist_pos.2 fun h ↦ hwne (Subtype.ext h)
    rw [Subtype.dist_eq] at hw
    let y : Sheets := ⟨sheetPt (toFan w) (q + 1), ⟨(toFan w, q + 1), rfl⟩⟩
    have hy : y ∈ ball x ε := by
      rw [mem_ball, Subtype.dist_eq, hb, Prod.dist_eq]
      simp only [y, base, sheetPt, apexPt, dist_self, mul_zero, Real.dist_eq, sub_zero]
      refine max_lt (lt_of_lt_of_le hw (div_le_self hε.le (by linarith [abs_nonneg (q : ℝ)]))) ?_
      rw [abs_mul, abs_of_pos hd]
      have h1 : |((q + 1 : ℚ) : ℝ)| ≤ |(q : ℝ)| + 1 := by
        push_cast; exact (abs_add_le _ _).trans (by simp)
      calc |((q + 1 : ℚ) : ℝ)| * dist (toFan w).val apex
          ≤ (|(q : ℝ)| + 2) * dist (toFan w).val apex := by gcongr; linarith
        _ < (|(q : ℝ)| + 2) * (ε / (|(q : ℝ)| + 2)) := by gcongr; exact hw
        _ = ε := by field_simp
    have := hball hy
    simp only [sheet, mem_ofPred_eq, y, sheetPt] at this
    push_cast at this
    nlinarith
  · -- elsewhere, change the slope a little
    have hd := dist_apex_pos hb
    obtain ⟨δ, hδ0, hδ⟩ := exists_rat_btwn (by positivity : (0 : ℝ) < ε / (dist x.val.1 apex + 1))
    have hzx : (z : ℝ × ℝ) = x.val.1 := by rw [hz]; rfl
    let y : Sheets := ⟨sheetPt z (q + δ), ⟨(z, q + δ), rfl⟩⟩
    have hy : y ∈ ball x ε := by
      rw [mem_ball, Subtype.dist_eq, Prod.dist_eq]
      simp only [y, sheetPt, hzx, dist_self, Real.dist_eq, hxq]
      refine max_lt hε ?_
      push_cast
      have hδ0' : (0 : ℝ) < δ := by exact_mod_cast hδ0
      rw [show ((q : ℝ) + δ) * dist x.val.1 apex - q * dist x.val.1 apex
          = δ * dist x.val.1 apex by ring, abs_of_pos (by positivity)]
      calc (δ : ℝ) * dist x.val.1 apex < ε / (dist x.val.1 apex + 1) * (dist x.val.1 apex + 1) := by
            gcongr; linarith
        _ = ε := by field_simp
    have := hball hy
    simp only [sheet, mem_ofPred_eq, y, sheetPt, hzx] at this
    push_cast at this
    have hδ0' : (0 : ℝ) < δ := by exact_mod_cast hδ0
    nlinarith

/-- The sheets do not form a Baire space: they are a countable union of closed sets with empty
interior. -/
theorem not_baireSpace : ¬ BaireSpace Sheets := by
  intro h
  have : Nonempty Sheets := ⟨base⟩
  obtain ⟨q, hq⟩ := nonempty_interior_of_iUnion_of_closed isClosed_sheet iUnion_sheet
  rw [interior_sheet] at hq
  exact not_nonempty_empty hq

end TopologyByExample.KnasterKuratowskiSheets

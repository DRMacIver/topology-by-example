/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.LeafBundle008
public import TopologyByExample.Theorems.LeafBundle022
import Mathlib.Order.Interval.Set.IsoIoo

/-!
# An ordered compactum with a subspace that is not locally orderable

The upper points of the double arrow over the open unit interval form a dense
copy of the Sorgenfrey line. A jump immediately below each such point gives the
half-open neighbourhoods of the line.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Subspaces

open DoubleArrow SorgenfreyLine

private theorem intervalParameters :
    ∃ r : SorgenfreyLine → unitInterval, StrictMono r ∧ (∀ x, 0 < r x ∧ r x < 1) ∧
      ∀ t, 0 < t → t < 1 → ∃ x, r x = t := by
  let e := orderIsoIooNegOneOne ℝ
  let u (x : SorgenfreyLine) := (e (toReal x)).val
  have hu : StrictMono u := fun _ _ h ↦ e.strictMono (toReal_lt_toReal.mpr h)
  have h₀ (x) : 0 < (u x + 1) / 2 := by
    have : -1 < u x := (e (toReal x)).property.1
    linarith
  have h₁ (x) : (u x + 1) / 2 < 1 := by
    have : u x < 1 := (e (toReal x)).property.2
    linarith
  refine ⟨fun x ↦ ⟨(u x + 1) / 2, (h₀ x).le, (h₁ x).le⟩, ?_, fun x ↦ ⟨h₀ x, h₁ x⟩, ?_⟩
  · intro x y h
    change (u x + 1) / 2 < (u y + 1) / 2
    linarith [hu h]
  · intro t ht ht'
    let v : Ioo (-1 : ℝ) 1 := ⟨2 * t.val - 1, by
      constructor <;> linarith [unitInterval.coe_pos.mpr ht, unitInterval.coe_lt_one.mpr ht']⟩
    refine ⟨toReal.symm (e.symm v), Subtype.ext ?_⟩
    change (u _ + 1) / 2 = t.val
    unfold u
    rw [RingEquiv.apply_symm_apply, e.apply_symm_apply]
    change (2 * t.val - 1 + 1) / 2 = t.val
    ring

private theorem upperWindow {U : Set DoubleArrow} {x : unitInterval} {hx : x < 1}
    (hu : U ∈ 𝓝 (upper x hx)) :
    ∃ b, x < b ∧ ∀ q : DoubleArrow, upper x hx ≤ q → proj q < b → q ∈ U := by
  obtain ⟨u, hu', hsub⟩ := exists_Ico_subset_of_mem_nhds hu
    ⟨lower 1 zero_lt_one, upper_lt_lower.mpr hx⟩
  have hb : x < proj u := by
    induction u using DoubleArrow.induction with
    | lower _ _ => exact upper_lt_lower.mp hu'
    | upper _ _ => exact upper_lt_upper.mp hu'
  exact ⟨_, hb, fun _ h h' ↦ hsub ⟨h, lt_of_proj_lt h'⟩⟩

private theorem betweenArrows {U : Set DoubleArrow} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ t : unitInterval, ∃ h : 0 < t, ∃ h' : t < 1, lower t h ∈ U ∧ upper t h' ∈ U := by
  obtain ⟨p, hp⟩ := hne
  induction p using DoubleArrow.induction with
  | lower x hx =>
    obtain ⟨l, hl, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hu.mem_nhds hp)
      ⟨upper 0 zero_lt_one, upper_lt_lower.mpr hx⟩
    have h : proj l < x := by
      induction l using DoubleArrow.induction with
      | lower _ _ => exact lower_lt_lower.mp hl
      | upper _ _ => exact upper_lt_lower.mp hl
    obtain ⟨t, hlt, htx⟩ := exists_between h
    refine ⟨t, unitInterval.nonneg'.trans_lt hlt, htx.trans_le unitInterval.le_one', ?_, ?_⟩
    · exact hsub ⟨lt_of_proj_lt hlt, lower_le_lower.mpr htx.le⟩
    · exact hsub ⟨lt_of_proj_lt hlt, upper_le_lower.mpr htx⟩
  | upper x hx =>
    obtain ⟨u, hx', hsub⟩ := upperWindow (hu.mem_nhds hp)
    obtain ⟨t, hxt, htu⟩ := exists_between hx'
    refine ⟨t, unitInterval.nonneg'.trans_lt hxt, htu.trans_le unitInterval.le_one', ?_, ?_⟩
    · exact hsub _ (upper_le_lower.mpr hxt) htu
    · exact hsub _ (upper_le_upper.mpr hxt.le) htu

/-- The upper arrow over the interval (0,1) gives a proper dense copy of the
Sorgenfrey line with empty interior in the double arrow. -/
theorem sorgenfreyDoubleArrow :
    ∃ f : SorgenfreyLine → DoubleArrow, IsEmbedding f ∧ range f ≠ univ ∧
      Dense (range f) ∧ ¬IsOpen (range f) := by
  obtain ⟨r, hr, h01, hs⟩ := intervalParameters
  let f (x : SorgenfreyLine) := upper (r x) (h01 x).2
  have hcont : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ SorgenfreyLine.isOpen_iff.mpr fun x hx ↦ ?_
    obtain ⟨u, hxu, hsub⟩ := upperWindow (hu.mem_nhds (show f x ∈ U from hx))
    obtain ⟨t, hxt, htu⟩ := exists_between hxu
    obtain ⟨y, rfl⟩ := hs t ((h01 x).1.trans hxt) (htu.trans_le unitInterval.le_one')
    exact ⟨y, hr.lt_iff_lt.mp hxt, fun z hz ↦ hsub _
      (upper_le_upper.mpr (hr.monotone hz.1)) ((hr hz.2).trans htu)⟩
  have he : IsEmbedding f := by
    refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
      (Filter.map_le_iff_le_comap.mp hcont.continuousAt) ?_, fun x y h ↦
        hr.injective (upper_inj.mp h)⟩
    intro U hu
    obtain ⟨y, hxy, hsub⟩ := (nhds_basis_Ico x).mem_iff.mp hu
    refine Filter.mem_comap.mpr ⟨Ioo (lower (r x) (h01 x).1) (f y),
      isOpen_Ioo.mem_nhds ⟨lower_lt_upper.mpr le_rfl, upper_lt_upper.mpr (hr hxy)⟩,
      fun z hz ↦ hsub ⟨hr.le_iff_le.mp (lower_lt_upper.mp hz.1),
        hr.lt_iff_lt.mp (upper_lt_upper.mp hz.2)⟩⟩
  have hno : ¬IsOpen (range f) := by
    intro ho
    obtain ⟨_, _, _, ⟨_, h⟩, _⟩ := betweenArrows ho (range_nonempty f)
    exact upper_ne_lower h
  refine ⟨f, he, fun h ↦ hno (h.symm ▸ isOpen_univ), dense_iff_inter_open.mpr ?_, hno⟩
  intro U hu hne
  obtain ⟨t, ht, ht', _, hu'⟩ := betweenArrows hu hne
  obtain ⟨x, rfl⟩ := hs t ht ht'
  exact ⟨f x, hu', mem_range_self x⟩

/-- The Sorgenfrey line is not even locally orderable. Its Gδ diagonal would give
local metrizability, hence a countable base by separability and Lindelöfness. -/
theorem sorgenfrey_not_locallyOrderable : ¬LocallyOrderableSpace SorgenfreyLine := by
  intro _
  have hd := gdeltaDiagonal_of_injective continuous_toReal toReal.injective
    isClosed_diagonal.isGδ
  have := LocallyOrderableSpace.localMetricDiagonal hd
  exact not_secondCountableTopology LocalMore.second_of_local

end TopologyByExample.Subspaces

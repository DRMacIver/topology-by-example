/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo
import TopologyByExample.Spaces.LongLine

/-!
# TBE-OP-5100: a non-compact strongly 2-homogeneous compact-open `T₀` space with no group structure

We prove `HomeomorphismGroupsRowMUA4x087CompactOpenHomeoGroupAndStrongly2HomogeneouHAB93C1`:
there exists a non-compact `T₀` space that admits no topological group structure, is strongly
2-homogeneous, and has a compact-open topological homeomorphism group.

Witness: the long line `LongLine`. It is non-compact, first-countable, Hausdorff, and not
perfectly normal (hence not metrizable), so by Birkhoff-Kakutani it admits no topological group
structure. It is locally compact, locally connected (open intervals form a connected open basis),
and Hausdorff, so `Homeo(LongLine)` is a topological group in the compact-open topology by Arens's
theorem. For strong 2-homogeneity, an order-reversing involution handles orientation reversal, and
any order-preserving pair `x₁ < x₂`, `y₁ < y₂` embeds inside a compact interval `[c, d] ≃ₜ [0, 1]`
where a 3-piece piecewise-linear homeomorphism fixing `c` and `d` extends by the identity outside
`[c, d]`.

Standard construction; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OrderDual
open TopologyByExample TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5100

private theorem not_metrizable : ¬MetrizableSpace LongLine := by
  intro _
  let _ : MetricSpace LongLine := TopologicalSpace.metrizableSpaceMetric LongLine
  exact LongLine.not_perfectlyNormalSpace ⟨fun _ hs ↦ hs.isGδ⟩

private theorem locallyConnected : LocallyConnectedSpace LongLine := by
  refine ⟨fun x ↦ ?_⟩
  refine (nhds_basis_Ioo x).to_hasBasis (fun p ⟨hp1, hp2⟩ ↦ ?_) (fun s hs ↦ ?_)
  · exact ⟨Ioo p.1 p.2, ⟨isOpen_Ioo, ⟨hp1, hp2⟩, ⟨⟨x, hp1, hp2⟩, isPreconnected_Ioo⟩⟩, Subset.rfl⟩
  · obtain ⟨p, ⟨hp1, hp2⟩, hsub⟩ := (nhds_basis_Ioo x).mem_iff.1 (hs.1.mem_nhds hs.2.1)
    exact ⟨p, ⟨hp1, hp2⟩, hsub⟩

private theorem compactOpen : CompactOpenHomeoGroup LongLine :=
  have _ : LocallyConnectedSpace LongLine := locallyConnected
  locallyCompact_locallyConnected_t2_compactOpenHomeoGroup

private def revFn (z : LongLine) : LongLine :=
  match ofLex z with
  | Sum.inl x => toLex (Sum.inr ((OrderDual.ofDual x : OpenLongRay) : LongRay))
  | Sum.inr y =>
    if h : ⊥ < y then toLex (Sum.inl (toDual (⟨y, h⟩ : OpenLongRay)))
    else toLex (Sum.inr ⊥)

private theorem revFn_invol (z : LongLine) : revFn (revFn z) = z := by
  obtain ⟨x | y, rfl⟩ := toLex.surjective z
  · have hpos : (⊥ : LongRay) < ((OrderDual.ofDual x : OpenLongRay) : LongRay) :=
      (OrderDual.ofDual x : OpenLongRay).property
    change revFn (toLex (Sum.inr ((OrderDual.ofDual x : OpenLongRay) : LongRay))) = _
    dsimp [revFn]
    simp only [hpos, ↓reduceDIte]
    rfl
  · by_cases h : ⊥ < y
    · change revFn (if h' : ⊥ < y then toLex (Sum.inl (toDual (⟨y, h'⟩ : OpenLongRay)))
        else toLex (Sum.inr ⊥)) = _
      simp only [h, ↓reduceDIte]
      rfl
    · have hy : y = ⊥ := le_antisymm (not_lt.1 h) bot_le
      subst hy
      simp only [revFn, ofLex_toLex, lt_irrefl, ↓reduceDIte]

private theorem revFn_anti : ∀ a b : LongLine, a ≤ b ↔ revFn b ≤ revFn a := by
  intro a b
  obtain ⟨x | y, rfl⟩ := toLex.surjective a <;> obtain ⟨x' | y', rfl⟩ := toLex.surjective b
  · dsimp [revFn]
    rw [Sum.Lex.inl_le_inl_iff, Sum.Lex.inr_le_inr_iff]
    rfl
  · dsimp [revFn]
    have h1 : toLex (Sum.inl x : OpenLongRayᵒᵈ ⊕ LongRay) ≤ toLex (Sum.inr y') :=
      Sum.Lex.inl_le_inr _ _
    simp only [h1, true_iff]
    by_cases h : ⊥ < y'
    · simp only [h, ↓reduceDIte]; exact Sum.Lex.inl_le_inr _ _
    · simp only [h, ↓reduceDIte]; exact Sum.Lex.inr_le_inr_iff.2 bot_le
  · dsimp [revFn]
    have h1 : ¬(toLex (Sum.inr y : OpenLongRayᵒᵈ ⊕ LongRay) ≤ toLex (Sum.inl x')) :=
      not_le_of_gt (Sum.Lex.inl_lt_inr _ _)
    simp only [h1, false_iff]
    by_cases h : ⊥ < y
    · simp only [h, ↓reduceDIte]; exact not_le_of_gt (Sum.Lex.inl_lt_inr _ _)
    · simp only [h, ↓reduceDIte, Sum.Lex.inr_le_inr_iff]
      exact not_le_of_gt (OrderDual.ofDual x' : OpenLongRay).property
  · dsimp [revFn]
    by_cases hy : ⊥ < y <;> by_cases hy' : ⊥ < y'
    · simp only [hy, hy', ↓reduceDIte, Sum.Lex.inr_le_inr_iff, Sum.Lex.inl_le_inl_iff]
      rfl
    · have hy'eq : y' = ⊥ := le_antisymm (not_lt.1 hy') bot_le
      subst hy'eq
      simp only [hy, lt_irrefl, ↓reduceDIte]
      have hL : ¬(toLex (Sum.inr y : OpenLongRayᵒᵈ ⊕ LongRay) ≤ toLex (Sum.inr ⊥)) := by
        rw [Sum.Lex.inr_le_inr_iff]; exact not_le_of_gt hy
      have hR : ¬(toLex (Sum.inr ⊥ : OpenLongRayᵒᵈ ⊕ LongRay) ≤
          toLex (Sum.inl (toDual (⟨y, hy⟩ : OpenLongRay)))) :=
        not_le_of_gt (Sum.Lex.inl_lt_inr _ _)
      exact iff_of_false hL hR
    · have hyeq : y = ⊥ := le_antisymm (not_lt.1 hy) bot_le
      subst hyeq
      simp only [lt_irrefl, hy', ↓reduceDIte]
      exact iff_of_true (Sum.Lex.inr_le_inr_iff.2 bot_le) (Sum.Lex.inl_le_inr _ _)
    · have hyeq : y = ⊥ := le_antisymm (not_lt.1 hy) bot_le
      have hy'eq : y' = ⊥ := le_antisymm (not_lt.1 hy') bot_le
      subst hyeq hy'eq
      simp only [lt_irrefl, ↓reduceDIte]

private def revHomeo : LongLine ≃ₜ LongLine :=
  let e : LongLine ≃o LongLineᵒᵈ :=
    { toFun := fun z ↦ toDual (revFn z)
      invFun := fun z ↦ revFn (ofDual z)
      left_inv := fun z ↦ revFn_invol z
      right_inv := fun z ↦ by simp [revFn_invol]
      map_rel_iff' := fun {a b} ↦ (revFn_anti a b).symm }
  e.toHomeomorph.trans
    { toEquiv := OrderDual.ofDual
      continuous_toFun := continuous_id
      continuous_invFun := continuous_id }

private def unitSymm : unitInterval ≃ₜ unitInterval where
  toFun t := ⟨1 - (t : ℝ), ⟨by linarith [t.property.2], by linarith [t.property.1]⟩⟩
  invFun t := ⟨1 - (t : ℝ), ⟨by linarith [t.property.2], by linarith [t.property.1]⟩⟩
  left_inv t := Subtype.ext (by dsimp; ring)
  right_inv t := Subtype.ext (by dsimp; ring)
  continuous_toFun := Continuous.subtype_mk (continuous_const.sub continuous_subtypeVal) _
  continuous_invFun := Continuous.subtype_mk (continuous_const.sub continuous_subtypeVal) _

private def pwLinReal (u₁ u₂ v₁ v₂ : ℝ) (t : ℝ) : ℝ :=
  if t ≤ u₁ then v₁ / u₁ * t
  else if t ≤ u₂ then v₁ + (v₂ - v₁) / (u₂ - u₁) * (t - u₁)
  else v₂ + (1 - v₂) / (1 - u₂) * (t - u₂)

private theorem pwLinReal_continuous {u₁ u₂ v₁ v₂ : ℝ} (hu1 : 0 < u₁) (hu12 : u₁ < u₂) :
    Continuous (pwLinReal u₁ u₂ v₁ v₂) := by
  let A : Set ℝ := Iic u₁
  let B : Set ℝ := Icc u₁ u₂
  let C : Set ℝ := Ici u₂
  have hcov : A ∪ (B ∪ C) = univ := by
    ext t; simp only [A, B, C, mem_union, mem_Iic, mem_Icc, mem_Ici, mem_univ, iff_true]
    rcases le_total t u₁ with h1 | h1
    · exact Or.inl h1
    · rcases le_total t u₂ with h2 | h2
      · exact Or.inr (Or.inl ⟨h1, h2⟩)
      · exact Or.inr (Or.inr h2)
  have hA : ContinuousOn (pwLinReal u₁ u₂ v₁ v₂) A := by
    refine (show Continuous (fun t : ℝ ↦ v₁ / u₁ * t) by fun_prop).continuousOn.congr fun t ht ↦ ?_
    have hle : t ≤ u₁ := ht
    simp [pwLinReal, hle]
  have hB : ContinuousOn (pwLinReal u₁ u₂ v₁ v₂) B := by
    refine (show Continuous (fun t : ℝ ↦ v₁ + (v₂ - v₁) / (u₂ - u₁) * (t - u₁))
      by fun_prop).continuousOn.congr fun t ⟨h1, h2⟩ ↦ ?_
    by_cases he : t = u₁
    · subst t; simp only [pwLinReal, le_rfl, ↓reduceIte, sub_self, mul_zero, add_zero]
      have : u₁ ≠ 0 := hu1.ne'; field_simp
    · have hnot : ¬t ≤ u₁ := not_le.2 (lt_of_le_of_ne h1 (Ne.symm he))
      simp only [pwLinReal, hnot, h2, ↓reduceIte]
  have hC : ContinuousOn (pwLinReal u₁ u₂ v₁ v₂) C := by
    refine (show Continuous (fun t : ℝ ↦ v₂ + (1 - v₂) / (1 - u₂) * (t - u₂))
      by fun_prop).continuousOn.congr fun t ht ↦ ?_
    have hge : u₂ ≤ t := ht
    have hnot1 : ¬t ≤ u₁ := not_le.2 (hu12.trans_le hge)
    by_cases he : t = u₂
    · subst t
      simp only [pwLinReal, hnot1, le_rfl, ↓reduceIte, sub_self, mul_zero, add_zero]
      have : u₂ - u₁ ≠ 0 := sub_ne_zero.2 hu12.ne'; field_simp; ring
    · have hnot2 : ¬t ≤ u₂ := not_le.2 (lt_of_le_of_ne hge (Ne.symm he))
      simp only [pwLinReal, hnot1, hnot2, ↓reduceIte]
  exact continuousOn_univ.1 (hcov ▸
    hA.union_of_isClosed (hB.union_of_isClosed hC isClosed_Icc isClosed_Ici)
      isClosed_Iic (isClosed_Icc.union isClosed_Ici))

private theorem pwLinReal_mem {u₁ u₂ v₁ v₂ t : ℝ} (hu1 : 0 < u₁) (hu12 : u₁ < u₂) (hu2 : u₂ < 1)
    (hv1 : 0 < v₁) (hv12 : v₁ < v₂) (hv2 : v₂ < 1) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    pwLinReal u₁ u₂ v₁ v₂ t ∈ unitInterval := by
  dsimp only [pwLinReal]
  split_ifs with h1 h2
  · refine ⟨by positivity, ?_⟩
    have : v₁ / u₁ * t ≤ v₁ := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hu1]; nlinarith
    linarith
  · have h1' : u₁ < t := not_le.1 h1
    have hd : 0 < u₂ - u₁ := sub_pos.2 hu12
    have hlow : 0 ≤ (v₂ - v₁) / (u₂ - u₁) * (t - u₁) :=
      mul_nonneg (div_nonneg (sub_nonneg.2 hv12.le) hd.le) (sub_nonneg.2 h1'.le)
    have hhi : (v₂ - v₁) / (u₂ - u₁) * (t - u₁) ≤ v₂ - v₁ := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hd]; nlinarith
    exact ⟨by linarith, by linarith⟩
  · have h2' : u₂ < t := not_le.1 h2
    have hd : 0 < 1 - u₂ := sub_pos.2 hu2
    have hlow : 0 ≤ (1 - v₂) / (1 - u₂) * (t - u₂) :=
      mul_nonneg (div_nonneg (sub_nonneg.2 hv2.le) hd.le) (sub_nonneg.2 h2'.le)
    have hhi : (1 - v₂) / (1 - u₂) * (t - u₂) ≤ 1 - v₂ := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hd]; nlinarith
    exact ⟨by linarith, by linarith⟩

private theorem pwLinReal_comp {u₁ u₂ v₁ v₂ t : ℝ} (hu1 : 0 < u₁) (hu12 : u₁ < u₂) (hu2 : u₂ < 1)
    (hv1 : 0 < v₁) (hv12 : v₁ < v₂) (hv2 : v₂ < 1) :
    pwLinReal v₁ v₂ u₁ u₂ (pwLinReal u₁ u₂ v₁ v₂ t) = t := by
  dsimp only [pwLinReal]
  by_cases h1 : t ≤ u₁
  · simp only [h1, ↓reduceIte]
    have hle : v₁ / u₁ * t ≤ v₁ := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hu1]; nlinarith
    simp only [hle, ↓reduceIte]
    have hu1' : u₁ ≠ 0 := hu1.ne'
    have hv1' : v₁ ≠ 0 := hv1.ne'
    field_simp
  · simp only [h1, ↓reduceIte]
    have h1' : u₁ < t := not_le.1 h1
    by_cases h2 : t ≤ u₂
    · simp only [h2, ↓reduceIte]
      have hd : 0 < u₂ - u₁ := sub_pos.2 hu12
      have hgt : ¬(v₁ + (v₂ - v₁) / (u₂ - u₁) * (t - u₁) ≤ v₁) := by
        have : 0 < (v₂ - v₁) / (u₂ - u₁) * (t - u₁) :=
          mul_pos (div_pos (sub_pos.2 hv12) hd) (sub_pos.2 h1')
        linarith
      have hle : v₁ + (v₂ - v₁) / (u₂ - u₁) * (t - u₁) ≤ v₂ := by
        have : (v₂ - v₁) / (u₂ - u₁) * (t - u₁) ≤ v₂ - v₁ := by
          rw [div_mul_eq_mul_div, div_le_iff₀ hd]; nlinarith
        linarith
      simp only [hgt, hle, ↓reduceIte]
      have hu' : u₂ - u₁ ≠ 0 := sub_ne_zero.2 hu12.ne'
      have hv' : v₂ - v₁ ≠ 0 := sub_ne_zero.2 hv12.ne'
      field_simp; ring
    · simp only [h2, ↓reduceIte]
      have h2' : u₂ < t := not_le.1 h2
      have hd : 0 < 1 - u₂ := sub_pos.2 hu2
      have hpos : 0 < (1 - v₂) / (1 - u₂) * (t - u₂) :=
        mul_pos (div_pos (sub_pos.2 hv2) hd) (sub_pos.2 h2')
      have hgt1 : ¬(v₂ + (1 - v₂) / (1 - u₂) * (t - u₂) ≤ v₁) := by linarith
      have hgt2 : ¬(v₂ + (1 - v₂) / (1 - u₂) * (t - u₂) ≤ v₂) := by linarith
      simp only [hgt1, hgt2, ↓reduceIte]
      have hu' : 1 - u₂ ≠ 0 := sub_ne_zero.2 hu2.ne'
      have hv' : 1 - v₂ ≠ 0 := sub_ne_zero.2 hv2.ne'
      field_simp; ring

private theorem stronglyTwoHomogeneous_lt {x₁ x₂ y₁ y₂ : LongLine} (hx : x₁ < x₂) (hy : y₁ < y₂) :
    ∃ h : LongLine ≃ₜ LongLine, h x₁ = y₁ ∧ h x₂ = y₂ := by
  obtain ⟨c, hcx1, hcy1⟩ : ∃ c : LongLine, c < x₁ ∧ c < y₁ := by
    rcases le_total x₁ y₁ with h | h
    · obtain ⟨c, hc⟩ := exists_lt x₁; exact ⟨c, hc, hc.trans_le h⟩
    · obtain ⟨c, hc⟩ := exists_lt y₁; exact ⟨c, hc.trans_le h, hc⟩
  obtain ⟨d, hx2d, hy2d⟩ : ∃ d : LongLine, x₂ < d ∧ y₂ < d := by
    rcases le_total x₂ y₂ with h | h
    · obtain ⟨d, hd⟩ := exists_gt y₂; exact ⟨d, h.trans_lt hd, hd⟩
    · obtain ⟨d, hd⟩ := exists_gt x₂; exact ⟨d, hd, h.trans_lt hd⟩
  have hcd : c < d := hcx1.trans (hx.trans hx2d)
  obtain ⟨e₀⟩ := LongLine.nonempty_homeomorph_Icc hcd
  let cI : Icc c d := ⟨c, left_mem_Icc.2 hcd.le⟩
  let dI : Icc c d := ⟨d, right_mem_Icc.2 hcd.le⟩
  have hIcc_pre : ∀ a b : Icc c d, IsPreconnected (Icc a b) := by
    intro a b
    have himg : (Subtype.val : Icc c d → LongLine) ⁻¹' Icc a.val b.val = Icc a b := rfl
    have heq : Subtype.val '' (Icc a b : Set (Icc c d)) = Icc a.val b.val := by
      ext z
      simp only [mem_image, mem_Icc, Subtype.exists]
      constructor
      · rintro ⟨w, _, ⟨h1, h2⟩, rfl⟩; exact ⟨h1, h2⟩
      · rintro ⟨h1, h2⟩
        exact ⟨z, ⟨a.property.1.trans h1, h2.trans b.property.2⟩, ⟨h1, h2⟩, rfl⟩
    exact (IsInducing.subtypeVal.isPreconnected_image (s := Icc a b)).1
      (heq ▸ isPreconnected_Icc)
  have hends : (e₀ cI = 0 ∧ e₀ dI = 1) ∨ (e₀ cI = 1 ∧ e₀ dI = 0) := by
    let p0 := e₀.symm 0
    let p1 := e₀.symm 1
    rcases le_total p0 p1 with hle | hle
    · have hpre : IsPreconnected ((fun t : unitInterval ↦ (t : ℝ)) '' (e₀ '' Icc p0 p1)) :=
        ((hIcc_pre p0 p1).image e₀ e₀.continuous.continuousOn).image _
          continuous_subtypeVal.continuousOn
      have h0m : (0 : ℝ) ∈ (fun t : unitInterval ↦ (t : ℝ)) '' (e₀ '' Icc p0 p1) :=
        ⟨0, ⟨p0, ⟨le_rfl, hle⟩, e₀.apply_symm_apply 0⟩, rfl⟩
      have h1m : (1 : ℝ) ∈ (fun t : unitInterval ↦ (t : ℝ)) '' (e₀ '' Icc p0 p1) :=
        ⟨1, ⟨p1, ⟨hle, le_rfl⟩, e₀.apply_symm_apply 1⟩, rfl⟩
      have hsub : ∀ z : Icc c d, z ∈ Icc p0 p1 := fun z ↦ by
        obtain ⟨t, ⟨w, hw, hwe⟩, hte⟩ := hpre.Icc_subset h0m h1m (e₀ z).property
        exact (e₀.injective (Subtype.ext hte.symm |>.trans hwe.symm)) ▸ hw
      have hp0 : p0 = cI := le_antisymm (hsub cI).1 p0.property.1
      have hp1 : p1 = dI := le_antisymm p1.property.2 (hsub dI).2
      exact Or.inl ⟨by rw [← hp0]; exact e₀.apply_symm_apply 0,
        by rw [← hp1]; exact e₀.apply_symm_apply 1⟩
    · have hpre : IsPreconnected ((fun t : unitInterval ↦ (t : ℝ)) '' (e₀ '' Icc p1 p0)) :=
        ((hIcc_pre p1 p0).image e₀ e₀.continuous.continuousOn).image _
          continuous_subtypeVal.continuousOn
      have h0m : (0 : ℝ) ∈ (fun t : unitInterval ↦ (t : ℝ)) '' (e₀ '' Icc p1 p0) :=
        ⟨0, ⟨p0, ⟨hle, le_rfl⟩, e₀.apply_symm_apply 0⟩, rfl⟩
      have h1m : (1 : ℝ) ∈ (fun t : unitInterval ↦ (t : ℝ)) '' (e₀ '' Icc p1 p0) :=
        ⟨1, ⟨p1, ⟨le_rfl, hle⟩, e₀.apply_symm_apply 1⟩, rfl⟩
      have hsub : ∀ z : Icc c d, z ∈ Icc p1 p0 := fun z ↦ by
        obtain ⟨t, ⟨w, hw, hwe⟩, hte⟩ := hpre.Icc_subset h0m h1m (e₀ z).property
        exact (e₀.injective (Subtype.ext hte.symm |>.trans hwe.symm)) ▸ hw
      have hp1 : p1 = cI := le_antisymm (hsub cI).1 p1.property.1
      have hp0 : p0 = dI := le_antisymm p0.property.2 (hsub dI).2
      exact Or.inr ⟨by rw [← hp1]; exact e₀.apply_symm_apply 1,
        by rw [← hp0]; exact e₀.apply_symm_apply 0⟩
  obtain ⟨e, hec, hed⟩ : ∃ e : Icc c d ≃ₜ unitInterval, e cI = 0 ∧ e dI = 1 := by
    rcases hends with ⟨h0, h1⟩ | ⟨h0, h1⟩
    · exact ⟨e₀, h0, h1⟩
    · refine ⟨e₀.trans unitSymm, ?_, ?_⟩
      · ext; simp [unitSymm, h0]
      · ext; simp [unitSymm, h1]
  have he_mono : StrictMono e := by
    intro a b hab
    by_contra hnot
    have hle : e b ≤ e a := not_lt.1 hnot
    have hpre : IsPreconnected ((fun t : unitInterval ↦ (t : ℝ)) '' (e '' Icc cI a)) :=
      ((hIcc_pre cI a).image e e.continuous.continuousOn).image _
        continuous_subtypeVal.continuousOn
    have h0m : (0 : ℝ) ∈ (fun t : unitInterval ↦ (t : ℝ)) '' (e '' Icc cI a) :=
      ⟨0, ⟨cI, ⟨le_rfl, a.property.1⟩, hec⟩, rfl⟩
    have ham : (e a : ℝ) ∈ (fun t : unitInterval ↦ (t : ℝ)) '' (e '' Icc cI a) :=
      ⟨e a, ⟨a, ⟨a.property.1, le_rfl⟩, rfl⟩, rfl⟩
    obtain ⟨t, ⟨w, hw, hwe⟩, hte⟩ := hpre.Icc_subset h0m ham ⟨(e b).property.1, hle⟩
    have hbw : b = w := e.injective (Subtype.ext hte.symm |>.trans hwe.symm)
    exact not_lt_of_ge (hbw ▸ hw.2) hab
  let x₁I : Icc c d := ⟨x₁, hcx1.le, (hx.trans hx2d).le⟩
  let x₂I : Icc c d := ⟨x₂, (hcx1.trans hx).le, hx2d.le⟩
  let y₁I : Icc c d := ⟨y₁, hcy1.le, (hy.trans hy2d).le⟩
  let y₂I : Icc c d := ⟨y₂, (hcy1.trans hy).le, hy2d.le⟩
  let u₁ : ℝ := (e x₁I : ℝ)
  let u₂ : ℝ := (e x₂I : ℝ)
  let v₁ : ℝ := (e y₁I : ℝ)
  let v₂ : ℝ := (e y₂I : ℝ)
  have hu1 : 0 < u₁ := by simpa [u₁, hec] using he_mono (show cI < x₁I from hcx1)
  have hu12 : u₁ < u₂ := he_mono (show x₁I < x₂I from hx)
  have hu2 : u₂ < 1 := by simpa [u₂, hed] using he_mono (show x₂I < dI from hx2d)
  have hv1 : 0 < v₁ := by simpa [v₁, hec] using he_mono (show cI < y₁I from hcy1)
  have hv12 : v₁ < v₂ := he_mono (show y₁I < y₂I from hy)
  have hv2 : v₂ < 1 := by simpa [v₂, hed] using he_mono (show y₂I < dI from hy2d)
  let φ : unitInterval ≃ₜ unitInterval :=
    { toFun := fun t ↦ ⟨pwLinReal u₁ u₂ v₁ v₂ t,
        pwLinReal_mem hu1 hu12 hu2 hv1 hv12 hv2 t.property.1 t.property.2⟩
      invFun := fun t ↦ ⟨pwLinReal v₁ v₂ u₁ u₂ t,
        pwLinReal_mem hv1 hv12 hv2 hu1 hu12 hu2 t.property.1 t.property.2⟩
      left_inv := fun t ↦ Subtype.ext (pwLinReal_comp hu1 hu12 hu2 hv1 hv12 hv2)
      right_inv := fun t ↦ Subtype.ext (pwLinReal_comp hv1 hv12 hv2 hu1 hu12 hu2)
      continuous_toFun :=
        Continuous.subtype_mk ((pwLinReal_continuous hu1 hu12).comp continuous_subtypeVal) _
      continuous_invFun :=
        Continuous.subtype_mk ((pwLinReal_continuous hv1 hv12).comp continuous_subtypeVal) _ }
  have hφ0 : φ 0 = 0 := Subtype.ext (by simp [φ, pwLinReal, hu1.le])
  have hφ1 : φ 1 = 1 := Subtype.ext (by
    change pwLinReal u₁ u₂ v₁ v₂ 1 = 1
    dsimp only [pwLinReal]
    have h1 : ¬(1 : ℝ) ≤ u₁ := not_le.2 (hu12.trans hu2)
    have h2 : ¬(1 : ℝ) ≤ u₂ := not_le.2 hu2
    simp only [h1, h2, ↓reduceIte]
    have : 1 - u₂ ≠ 0 := sub_ne_zero.2 hu2.ne'; field_simp; ring)
  have hφu1 : φ (e x₁I) = e y₁I := Subtype.ext (by
    change pwLinReal u₁ u₂ v₁ v₂ u₁ = v₁
    dsimp only [pwLinReal]; simp only [le_rfl, ↓reduceIte]
    have : u₁ ≠ 0 := hu1.ne'; field_simp)
  have hφu2 : φ (e x₂I) = e y₂I := Subtype.ext (by
    change pwLinReal u₁ u₂ v₁ v₂ u₂ = v₂
    dsimp only [pwLinReal]
    have h1 : ¬u₂ ≤ u₁ := not_le.2 hu12
    simp only [h1, le_rfl, ↓reduceIte]
    have : u₂ - u₁ ≠ 0 := sub_ne_zero.2 hu12.ne'; field_simp; ring)
  let ψ : Icc c d ≃ₜ Icc c d := (e.trans φ).trans e.symm
  have hψc : ψ cI = cI := by
    change e.symm (φ (e cI)) = cI; rw [hec, hφ0, ← hec, e.symm_apply_apply]
  have hψd : ψ dI = dI := by
    change e.symm (φ (e dI)) = dI; rw [hed, hφ1, ← hed, e.symm_apply_apply]
  have hψc' : ψ.symm cI = cI := by
    conv_lhs => rw [← hψc]
    exact ψ.symm_apply_apply cI
  have hψd' : ψ.symm dI = dI := by
    conv_lhs => rw [← hψd]
    exact ψ.symm_apply_apply dI
  let extFn : (Icc c d ≃ₜ Icc c d) → LongLine → LongLine := fun g z ↦
    if hz : z ∈ Icc c d then (g ⟨z, hz⟩).val else z
  have hext_cont : ∀ g : Icc c d ≃ₜ Icc c d, g cI = cI → g dI = dI → Continuous (extFn g) := by
    intro g hgc hgd
    have hcov : Iic c ∪ (Icc c d ∪ Ici d) = univ := by
      ext z; simp only [mem_union, mem_Iic, mem_Icc, mem_Ici, mem_univ, iff_true]
      rcases le_total z c with h1 | h1
      · exact Or.inl h1
      · rcases le_total z d with h2 | h2
        · exact Or.inr (Or.inl ⟨h1, h2⟩)
        · exact Or.inr (Or.inr h2)
    have hL : ContinuousOn (extFn g) (Iic c) := by
      refine continuous_id.continuousOn.congr fun z hz ↦ ?_
      by_cases hmem : z ∈ Icc c d
      · have hzc : z = c := le_antisymm hz hmem.1
        subst hzc; dsimp [extFn]; simp only [hmem, ↓reduceDIte]; exact congrArg Subtype.val hgc
      · dsimp [extFn]; simp only [hmem, ↓reduceDIte]
    have hM : ContinuousOn (extFn g) (Icc c d) := by
      rw [continuousOn_iff_continuous_domRestrict]
      have hdom : (Icc c d).domRestrict (extFn g) = fun w ↦ (g w).val := by
        funext w; dsimp [domRestrict, extFn]; simp only [w.property, ↓reduceDIte]
      rw [hdom]
      exact continuous_subtypeVal.comp g.continuous
    have hR : ContinuousOn (extFn g) (Ici d) := by
      refine continuous_id.continuousOn.congr fun z hz ↦ ?_
      by_cases hmem : z ∈ Icc c d
      · have hzd : z = d := le_antisymm hmem.2 hz
        subst hzd; dsimp [extFn]; simp only [hmem, ↓reduceDIte]; exact congrArg Subtype.val hgd
      · dsimp [extFn]; simp only [hmem, ↓reduceDIte]
    exact continuousOn_univ.1 (hcov ▸
      hL.union_of_isClosed (hM.union_of_isClosed hR isClosed_Icc isClosed_Ici)
        isClosed_Iic (isClosed_Icc.union isClosed_Ici))
  let F : LongLine ≃ₜ LongLine :=
    { toFun := extFn ψ
      invFun := extFn ψ.symm
      left_inv := fun z ↦ by
        by_cases hz : z ∈ Icc c d
        · dsimp [extFn]; simp only [hz, (ψ ⟨z, hz⟩).property, ↓reduceDIte]
          exact congrArg Subtype.val (ψ.symm_apply_apply ⟨z, hz⟩)
        · dsimp [extFn]; simp only [hz, ↓reduceDIte]
      right_inv := fun z ↦ by
        by_cases hz : z ∈ Icc c d
        · dsimp [extFn]; simp only [hz, (ψ.symm ⟨z, hz⟩).property, ↓reduceDIte]
          exact congrArg Subtype.val (ψ.apply_symm_apply ⟨z, hz⟩)
        · dsimp [extFn]; simp only [hz, ↓reduceDIte]
      continuous_toFun := hext_cont ψ hψc hψd
      continuous_invFun := hext_cont ψ.symm hψc' hψd' }
  refine ⟨F, ?_, ?_⟩
  · change extFn ψ x₁ = y₁
    have hx1m : x₁ ∈ Icc c d := x₁I.property
    simp only [extFn, hx1m, ↓reduceDIte]
    have h1 : ψ x₁I = y₁I := by
      change e.symm (φ (e x₁I)) = y₁I; rw [hφu1, e.symm_apply_apply]
    exact congrArg Subtype.val h1
  · change extFn ψ x₂ = y₂
    have hx2m : x₂ ∈ Icc c d := x₂I.property
    simp only [extFn, hx2m, ↓reduceDIte]
    have h2 : ψ x₂I = y₂I := by
      change e.symm (φ (e x₂I)) = y₂I; rw [hφu2, e.symm_apply_apply]
    exact congrArg Subtype.val h2

private theorem stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace LongLine := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  rcases lt_or_gt_of_ne hx with hxlt | hxgt <;> rcases lt_or_gt_of_ne hy with hylt | hygt
  · exact stronglyTwoHomogeneous_lt hxlt hylt
  · have hlt : revHomeo y₁ < revHomeo y₂ := by
      have : revFn y₁ < revFn y₂ := lt_of_le_of_ne ((revFn_anti y₂ y₁).1 hygt.le)
        (fun heq ↦ hygt.ne' (by have := congrArg revFn heq; simpa [revFn_invol] using this))
      exact this
    obtain ⟨h, h1, h2⟩ := stronglyTwoHomogeneous_lt hxlt hlt
    refine ⟨h.trans revHomeo, ?_, ?_⟩
    · change revFn (h x₁) = y₁; rw [h1]; exact revFn_invol y₁
    · change revFn (h x₂) = y₂; rw [h2]; exact revFn_invol y₂
  · have hlt : revHomeo x₁ < revHomeo x₂ := by
      have : revFn x₁ < revFn x₂ := lt_of_le_of_ne ((revFn_anti x₂ x₁).1 hxgt.le)
        (fun heq ↦ hxgt.ne' (by have := congrArg revFn heq; simpa [revFn_invol] using this))
      exact this
    obtain ⟨h, h1, h2⟩ := stronglyTwoHomogeneous_lt hlt hylt
    exact ⟨revHomeo.trans h, by simpa using h1, by simpa using h2⟩
  · obtain ⟨h, h1, h2⟩ := stronglyTwoHomogeneous_lt hxgt hygt
    exact ⟨h, h2, h1⟩

/-- Solution to TBE-OP-5100. -/
theorem proved : HomeomorphismGroupsRowMUA4x087CompactOpenHomeoGroupAndStrongly2HomogeneouHAB93C1 :=
  ⟨LongLine, inferInstance,
    not_admitsTopologicalGroupStructure_of_firstCountable_not_metrizable not_metrizable,
    LongLine.not_compactSpace, compactOpen, stronglyTwoHomogeneous, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5100

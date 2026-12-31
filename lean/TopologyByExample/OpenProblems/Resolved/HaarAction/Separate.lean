/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.HaarAction.Average
import Mathlib.Tactic

/-!
# Separating points and closed sets by bounded right uniformly continuous functions

Choose the averaging window near the identity and a height strictly
between the two function values. Compact positive sets in the window
meet the original group times the line. Thus the subgraph has full
measure in the window at the given point and zero measure on the
given closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology MeasureTheory
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.HaarAction

open Opit2Ch38To55 MeasureTheory.Measure

variable {G H X : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [Group H] [TopologicalSpace H] [TopologicalSpace X]
  {j : G →* H} {act : G → X → X}

theorem cutoff [CompletelyRegularSpace X] (ha : IsGAction act)
    {x : X} {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ f : X → ℝ, Continuous f ∧ ∃ W ∈ 𝓝 (1 : G), ∀ g ∈ W,
      3 / 4 < f (act g⁻¹ x) ∧ ∀ y ∉ U, f (act g⁻¹ y) = 0 := by
  have hx : {p : G × X | act p.1 p.2 ∈ U} ∈ 𝓝 (1, x) :=
    ha.1.continuousAt.preimage_mem_nhds (by simpa only [ha.2.1] using hu)
  obtain ⟨W, hw, V, hv, hsub⟩ := mem_nhds_prod_iff.mp hx
  obtain ⟨u, hcu, hux, huv⟩ := CompletelyRegularSpace.completely_regular x (interior V)ᶜ
    isOpen_interior.isClosed_compl (not_not.mpr (mem_interior_iff_mem_nhds.mpr hv))
  let f : X → ℝ := fun y ↦ 1 - (u y : ℝ)
  have hc : Continuous f := continuous_const.sub (continuous_subtypeVal.comp hcu)
  have ht : Continuous (fun g : G ↦ f (act g⁻¹ x)) :=
    hc.comp (ha.1.comp (continuous_inv.prodMk continuous_const))
  have ho : {g : G | 3 / 4 < f (act g⁻¹ x)} ∈ 𝓝 1 := by
    refine ht.continuousAt.preimage_mem_nhds (Ioi_mem_nhds ?_)
    norm_num [f, ha.2.1, hux]
  refine ⟨f, hc, _, inter_mem hw ho, fun g hg ↦ ⟨hg.2, ?_⟩⟩
  intro y hy
  have hn : act g⁻¹ y ∉ interior V := by
    intro h
    have hh : act g (act g⁻¹ y) ∈ U :=
      hsub (show (g, act g⁻¹ y) ∈ W ×ˢ V from ⟨hg.1, interior_subset h⟩)
    rw [← ha.2.2, mul_inv_cancel, ha.2.1] at hh
    exact hy hh
  simp [f, huv hn]

omit [IsTopologicalGroup G] in
theorem window (he : IsEmbedding j) [LocallyCompactSpace H]
    {W : Set G} (hw : W ∈ 𝓝 (1 : G)) :
    ∃ K : Set (H × Line), IsCompact K ∧ (1, Multiplicative.ofAdd (1 / 2 : ℝ)) ∈ interior K ∧
      ∀ (g : G) (t : Line), (j g, t) ∈ K → g ∈ W ∧ 1 / 4 < t.toAdd ∧ t.toAdd < 3 / 4 := by
  rw [he.isInducing.nhds_eq_comap, map_one] at hw
  obtain ⟨D, hd, hs⟩ := mem_comap.mp hw
  obtain ⟨V, hvd, hvo, hv⟩ := mem_nhds_iff.mp hd
  let J : Set Line := Multiplicative.toAdd ⁻¹' Ioo (1 / 4 : ℝ) (3 / 4)
  have hm : Multiplicative.ofAdd (1 / 2 : ℝ) ∈ J := by
    change (1 / 4 : ℝ) < 1 / 2 ∧ (1 / 2 : ℝ) < 3 / 4
    norm_num
  obtain ⟨K, hk, hi, hsub⟩ := exists_compact_subset
    (hvo.prod (show IsOpen J from isOpen_Ioo.preimage continuous_toAdd)) (mk_mem_prod hv hm)
  exact ⟨K, hk, hi, fun g t ht ↦ ⟨hs (hvd (hsub ht).1), (hsub ht).2⟩⟩


/-- Separation in any group with a locally compact hull as above. -/
theorem separate [T2Space H] [IsTopologicalGroup H] [LocallyCompactSpace H]
    [CompletelyRegularSpace X] (he : IsEmbedding j) (hj : Thick j) (ha : IsGAction act)
    {x : X} {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ u : X → ℝ, IsRUCGFunc act u ∧ 0 < u x ∧ ∀ y ∉ U, u y = 0 := by
  obtain ⟨f, hf, W, hw, hwf⟩ := cutoff ha hu
  obtain ⟨K, hk, hi, hsub⟩ := window he hw
  let : MeasurableSpace (H × Line) := borel _
  have : BorelSpace (H × Line) := ⟨rfl⟩
  let μ : Measure (H × Line) := haar
  let A := cut j act f (· ≤ ·)
  let B := cut j act f (· ≥ ·)
  have hc : IsClosed A := isClosed_closure
  have hd : IsClosed B := isClosed_closure
  refine ⟨score μ K A, score_ruc μ he hj ha hf hk, ?_, ?_⟩
  · have hp : μ K ≠ 0 := (measure_pos_of_mem_nhds μ
      (mem_interior_iff_mem_nhds.mp hi)).ne'
    refine ENNReal.toReal_pos ?_ (hk.inter_right (slice_closed hc x)).measure_lt_top.ne
    intro hz
    have hb : μ (K ∩ slice B x) = 0 := by
      by_contra h
      obtain ⟨⟨g, t⟩, ht, ht'⟩ := positive_meets μ (thick_product hj)
        (hk.inter_right (slice_closed hd x)) h
      obtain ⟨hg, _, hlt⟩ := hsub g t ht
      exact (trace_ge he ha hf ht').not_gt (hlt.trans (hwf g hg).1)
    have hz' := measure_union_null hz hb
    rw [← inter_union_distrib_left, covers hj act f x, inter_univ] at hz'
    exact hp hz'
  · intro y hy
    have hz : μ (K ∩ slice A y) = 0 := by
      by_contra h
      obtain ⟨⟨g, t⟩, ht, ht'⟩ := positive_meets μ (thick_product hj)
        (hk.inter_right (slice_closed hc y)) h
      obtain ⟨hg, hlt, _⟩ := hsub g t ht
      have hh : t.toAdd ≤ f (act g⁻¹ y) := trace_le he ha hf ht'
      rw [(hwf g hg).2 y hy] at hh
      linarith
    simp only [score, measureReal_def, hz, ENNReal.toReal_zero]
end TopologyByExample.OpenProblems.Resolved.HaarAction

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.HaarAction.Local
public import Mathlib.MeasureTheory.Measure.Haar.Basic
import Mathlib.Tactic

/-!
# Haar measure and a Gδ-dense subgroup

Every compact set of positive measure meets the subgroup. Indeed,
choose a point of the support of its restriction. Translations
preserving the set modulo null sets carry this point back into it.
The translations with that property include a Gδ neighbourhood
intersection at the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology MeasureTheory
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.HaarAction

open MeasureTheory.Measure

variable {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H]
    [LocallyCompactSpace H] [MeasurableSpace H] [BorelSpace H]
    (μ : Measure H) [IsHaarMeasure μ] [Regular μ]

theorem positive_meets {G : Type} {j : G → H} (hj : Thick j)
    {K : Set H} (hk : IsCompact K) (hm : μ K ≠ 0) : ∃ g, j g ∈ K := by
  have hp : ∃ p ∈ K, ∀ V ∈ 𝓝 p, μ (V ∩ K) ≠ 0 := by
    by_contra! h
    apply hm
    refine hk.induction_on (by simp) (fun _ _ hst he ↦ measure_mono_null hst he)
      (fun _ _ hs ht ↦ measure_union_null hs ht) ?_
    intro x hx
    obtain ⟨V, hv, he⟩ := h x hx
    exact ⟨V ∩ K, inter_mem (mem_nhdsWithin_of_mem_nhds hv) self_mem_nhdsWithin, he⟩
  obtain ⟨p, -, hp⟩ := hp
  let d (x : H) := μ ((x * p⁻¹) • K \ K)
  have hd : Tendsto d (𝓝 p) (𝓝 0) :=
    (tendsto_measure_smul_sdiff_isCompact_isClosed hk hk.isClosed).comp
      (show Tendsto (fun x ↦ x * p⁻¹) (𝓝 p) (𝓝 1) by
        simpa using (continuous_mul_const p⁻¹).tendsto p)
  obtain ⟨U, hu, he⟩ := (isClosed_singleton (X := ENNReal) (x := 0)).isGδ.eq_iInter_nat
  obtain ⟨g, hg⟩ := hj p (fun n ↦ d ⁻¹' U n) fun n ↦
    hd ((hu n).mem_nhds (mem_iInter.mp (he ▸ mem_singleton 0) n))
  have hz : d (j g) = 0 := Set.mem_singleton_iff.mp (he.symm ▸ mem_iInter.mpr hg)
  refine ⟨g, ?_⟩
  by_contra h
  let a := j g * p⁻¹
  have hv : (fun x ↦ a * x) ⁻¹' Kᶜ ∈ 𝓝 p :=
    (continuous_const.mul continuous_id).continuousAt
      (hk.isClosed.isOpen_compl.mem_nhds (by simpa [a] using h))
  apply hp _ hv
  rw [← measure_smul μ a]
  refine measure_mono_null ?_ hz
  exact smul_set_subset_iff.mpr fun x hx ↦ ⟨smul_mem_smul_set hx.2, hx.1⟩

theorem small_overlap {K : Set H} (hk : IsCompact K) (hm : μ K ≠ 0) :
    ∀ᶠ g in 𝓝 (1 : H), μ (g • K ∩ K) ≠ 0 := by
  filter_upwards [eventually_nhds_one_measure_smul_sdiff_lt (μ := μ) hk hk.isClosed hm] with g hg
  intro h
  have he := measure_inter_add_sdiff (μ := μ) (g • K) hk.measurableSet
  rw [h, zero_add, measure_smul] at he
  exact hg.ne he

/-- Write the vertical translations multiplicatively. -/
abbrev Line := Multiplicative ℝ

theorem thick_product {G H : Type} [TopologicalSpace H] {j : G → H} (hj : Thick j) :
    Thick (fun p : G × Line ↦ (j p.1, p.2)) := by
  rintro ⟨a, t⟩ V h
  obtain ⟨g, hg⟩ := hj a (fun n ↦ (fun x ↦ (x, t)) ⁻¹' V n) fun n ↦
    (continuous_id.prodMk continuous_const).continuousAt (h n)
  exact ⟨(g, t), hg⟩

omit [MeasurableSpace H] [BorelSpace H] in
theorem graph_null [MeasurableSpace (H × Line)] [BorelSpace (H × Line)]
    (ν : Measure (H × Line)) [IsHaarMeasure ν] [Regular ν]
    {G : Type} {j : G → H} (hj : Thick j)
    {K : Set (H × Line)} (hk : IsCompact K)
    (hg : ∀ g s t, (j g, s) ∈ K → (j g, t) ∈ K → s = t) : ν K = 0 := by
  by_contra h
  let shift (r : ℝ) : H × Line := (1, Multiplicative.ofAdd r)
  have ht : Tendsto shift (𝓝[>] 0) (𝓝 1) :=
    (continuous_const.prodMk continuous_ofAdd).continuousWithinAt
  obtain ⟨r, hr, hp⟩ := ((eventually_mem_nhdsWithin).and
    (ht.eventually (small_overlap ν hk h))).exists
  have hc : IsCompact (shift r • K ∩ K) :=
    (hk.smul (shift r)).inter_right hk.isClosed
  obtain ⟨⟨g, s⟩, hm, hn⟩ := positive_meets ν (thick_product hj) hc hp
  have he : (j g, (Multiplicative.ofAdd r)⁻¹ * s) ∈ K := by
    simpa [shift] using (show (shift r)⁻¹ • (j g, s) ∈ K from
      mem_smul_set_iff_inv_smul_mem.mp hm)
  have heq := hg g _ _ he hn
  have h0 := mul_right_cancel (heq.trans (one_mul s).symm)
  exact (show 0 < r from hr).ne (show r = 0 from inv_eq_one.mp h0).symm

end TopologyByExample.OpenProblems.Resolved.HaarAction

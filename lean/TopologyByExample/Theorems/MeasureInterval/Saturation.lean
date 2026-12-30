/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeasureInterval.Measurable
public import TopologyByExample.Theorems.BooleanSierpinski.Difference
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Axioms.CichonDiagram

/-!
# Rational translates and the density of a measure refinement

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.MeasureInterval

open Cardinal hiding univ
open CardinalCharacteristics Cardinals BooleanSierpinski
open scoped Pointwise

/-- Union of all rational translates. -/
def saturation (A : Set ℝ) : Set ℝ := ⋃ q : ℚ, (· + (q : ℝ)) ⁻¹' A

variable {A B S : Set ℝ}

/-- Rational translates of a positive outer measure set meet every
positive measurable set. -/
theorem meets_saturation (ha : volume A ≠ 0) (hb : MeasurableSet B)
    (hp : volume B ≠ 0) : (B ∩ saturation A).Nonempty := by
  suffices (A ∩ saturation B).Nonempty by
    obtain ⟨x, hx, hy⟩ := this
    obtain ⟨q, hq⟩ := mem_iUnion.mp hy
    refine ⟨x + q, hq, mem_iUnion.mpr ⟨-q, ?_⟩⟩
    simpa using hx
  by_contra hn
  let C := saturation B
  have hm : MeasurableSet C :=
    MeasurableSet.iUnion fun q ↦ hb.preimage (measurable_id.add measurable_const)
  have hC : volume C ≠ 0 := by
    intro h
    exact hp (measure_mono_null (fun x hx ↦ mem_iUnion.mpr ⟨0, by simpa⟩) h)
  have hc : volume Cᶜ ≠ 0 :=
    fun h ↦ ha (measure_mono_null (show A ⊆ Cᶜ from fun x hx hm ↦ hn ⟨x, hx, hm⟩) h)
  obtain ⟨_, h, q, rfl⟩ := Rat.isDenseEmbedding_coe_real.dense.inter_open_nonempty _
    isOpen_interior (interior_difference hm hm.compl hC hc)
  obtain ⟨x, hx, y, hy, he⟩ := Set.mem_sub.mp (interior_subset h)
  obtain ⟨r, hr⟩ := mem_iUnion.mp hx
  refine hy (mem_iUnion.mpr ⟨q + r, ?_⟩)
  change y + ((q + r : ℚ) : ℝ) ∈ B
  rw [Rat.cast_add, ← he, show y + (x - y + r) = x + r by ring]
  exact hr

/-- The saturated set does not increase infinite cardinality. -/
theorem saturation_card (A : Set ℝ) : #(saturation A) ≤ max ℵ₀ #A := by
  let f (u : ℚ × A) := (u.2 : ℝ) - (u.1 : ℝ)
  have hs : saturation A ⊆ range f := by
    intro x hx
    obtain ⟨q, hq⟩ := mem_iUnion.mp hx
    exact ⟨(q, ⟨x + q, hq⟩), add_sub_cancel_right _ _⟩
  refine (mk_le_mk_of_subset hs).trans (mk_range_le.trans ?_)
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le (le_max_left _ _) (mk_le_aleph0.trans (le_max_left _ _)) (le_max_right _ _)

/-- Saturate and take the trace on a measurable refinement. -/
theorem dense_saturation (hf : volume S ≠ ∞) (hm : NullMeasurableSet S volume)
    (ha : volume A ≠ 0) : Dense ((project (S := S)) ⁻¹' saturation A) := by
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  have h := measurable_image hf hm ho.baireMeasurableSet
  obtain ⟨B, hb, hB, he⟩ := h.exists_measurable_subset_ae_eq
  obtain ⟨x, hx, hh⟩ := meets_saturation ha hB
    ((measure_congr he).trans_ne (positive_open hf ho hn))
  obtain ⟨y, hy, rfl⟩ := hb hx
  exact ⟨y, hy, hh⟩

/-- On a Lebesgue measurable set of positive finite measure the
density is exactly the uniformity number of the null ideal. -/
theorem density_eq (hf : volume S ≠ ∞) (hm : NullMeasurableSet S volume) (hp : volume S ≠ 0) :
    density (Space S) = nullUniformityNumber := by
  apply le_antisymm
  · have hne : {κ | ∃ A : Set ℝ, volume A ≠ 0 ∧ #A = κ}.Nonempty :=
      ⟨_, univ, by simp, rfl⟩
    obtain ⟨A, ha, hc⟩ := csInf_mem hne
    have hk : ℵ₀ ≤ nullUniformityNumber :=
      (aleph0_le_aleph _).trans aleph_one_le_nullUniformityNumber
    apply (density_le_iff hk).mpr
    refine ⟨_, dense_saturation hf hm ha, ?_⟩
    rw [← mk_image_eq project_injective]
    refine (mk_le_mk_of_subset (image_preimage_subset _ _)).trans ((saturation_card A).trans ?_)
    exact max_le hk hc.le
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density (Space S)
  have hn : volume (project '' D) ≠ 0 := by
    intro hz
    have he := (isClosed_of_null hz).closure_eq.symm.trans hd.closure_eq
    rw [he, image_univ] at hz
    exact project_nonnull hp hz
  have hn' : nullUniformityNumber ≤ #(project '' D) := csInf_le' ⟨_, hn, rfl⟩
  exact hn'.trans (mk_image_le.trans hc)

/-- Rational translates of a positive outer measure set meet every positive
Lebesgue measurable set, and are dense in every measurable refinement. -/
theorem saturation_dense (ha : volume A ≠ 0) :
    (∀ C : Set ℝ, NullMeasurableSet C volume → volume C ≠ 0 → (C ∩ saturation A).Nonempty) ∧
    ∀ T : Set ℝ, volume T ≠ ∞ → NullMeasurableSet T volume →
      Dense ((project (S := T)) ⁻¹' saturation A) := by
  refine ⟨fun C hC hp ↦ ?_, fun T hf hm ↦ dense_saturation hf hm ha⟩
  obtain ⟨B, hb, hB, he⟩ := hC.exists_measurable_subset_ae_eq
  exact (meets_saturation ha hB ((measure_congr he).trans_ne hp)).mono
    (inter_subset_inter_left _ hb)

end TopologyByExample.MeasureInterval

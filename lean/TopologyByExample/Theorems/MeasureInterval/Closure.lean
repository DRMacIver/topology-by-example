/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeasureInterval.Measurable

/-!
# Recovering closures and dense sets from outer measure

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.MeasureInterval

open BooleanSierpinski

variable {S : Set ℝ} {U V : Set ℝ}

/-- The clopen algebra of the measure refinement is the algebra of Borel
tests on the hull, ordered modulo null sets. -/
theorem trace_subset_iff (hf : volume S ≠ ∞) (hu : MeasurableSet U) (hv : MeasurableSet V) :
    (model S).trace U ⊆ (model S).trace V ↔ volume ((hull S ∩ U) \ V) = 0 := by
  refine ⟨fun h ↦ ?_, trace_mono_ae⟩
  by_contra hn
  obtain ⟨x, hx⟩ := (trace_nonempty (U := (hull S ∩ U) \ V) hf
    (((measurable_hull S).inter hu).inter hv.compl)
    (sdiff_subset.trans inter_subset_left)).mpr hn
  have hm : U ∈ point (project x) := mem_of_superset hx (sdiff_subset.trans inter_subset_right)
  have hm' : Vᶜ ∈ point (project x) := mem_of_superset hx fun _ hy ↦ hy.2
  exact Ultrafilter.compl_mem_iff_notMem.mp hm' (h hm)

/-- Every clopen subset is represented by a Borel test, uniquely up
to null sets on the hull. -/
theorem clopen_tests (hf : volume S ≠ ∞) (W : Set (Space S)) :
    IsClopen W ↔ ∃ U : Set ℝ, MeasurableSet U ∧ W = (model S).trace U := by
  refine ⟨fun h ↦ ?_, ?_⟩
  · simpa [h.1.closure_eq] using closure_open hf h.2
  rintro ⟨U, hu, rfl⟩
  exact (model S).isClopen_trace hu

variable (D : Set (Space S))

/-- The exceptional points of D rejecting its hull form a null set. -/
theorem null_rejections :
    volume (project '' (D \ (model S).trace (hull (project '' D)))) = 0 := by
  refine measure_eq_zero_iff_ae_notMem.mpr ?_
  filter_upwards [ae_mem (measurable_hull (project '' D))] with x hx
  rintro ⟨z, hz, rfl⟩
  exact hz.2 (hx (subset_hull _ (mem_image_of_mem project hz.1)))

/-- The closure adds exactly the points accepting the measurable hull
of the projected set. -/
theorem closure_eq (hf : volume S ≠ ∞) :
    closure D = D ∪ (model S).trace (hull (project '' D)) := by
  refine Subset.antisymm (closure_minimal subset_union_left ?_)
    (union_subset subset_closure (hull_subset_closure hf _))
  have h := (isClosed_of_null (null_rejections D)).union
    ((model S).isClopen_trace (measurable_hull (project '' D))).1
  rwa [sdiff_union_self] at h

/-- Taking closure preserves outer measure, also for nonmeasurable sets. -/
theorem measure_closure (hf : volume S ≠ ∞) :
    volume (project '' closure D) = volume (project '' D) := by
  refine le_antisymm (le_trans ?_ (measure_hull (project '' D)).le)
    (measure_mono (image_mono subset_closure))
  refine measure_mono_ae ?_
  filter_upwards [ae_mem (measurable_hull (project '' D)).compl] with t ht
  rintro ⟨x, hx, rfl⟩
  rw [closure_eq D hf] at hx
  rcases hx with hd | hm
  · exact subset_hull _ (mem_image_of_mem _ hd)
  exact not_not.mp fun hn ↦ Ultrafilter.compl_mem_iff_notMem.mp (ht hn) hm

/-- Density is exactly full outer measure, without any measurability
assumption on either the set or its ambient space. -/
theorem dense_iff (hf : volume S ≠ ∞) :
    Dense D ↔ volume (project '' D) = volume S := by
  constructor
  · intro hd
    rw [← measure_closure D hf, hd.closure_eq, image_univ]
    refine le_antisymm (measure_mono (range_subset_iff.mpr mem_base)) (measure_mono_ae ?_)
    filter_upwards [ae_mem (measurable_hull S)] with t ht hs
    exact ⟨⟨⟨t, hs, ht (subset_hull _ hs)⟩⟩, rfl⟩
  intro he
  have hs : project '' D ⊆ S := image_subset_iff.mpr fun x _ ↦ mem_base x
  have hm : volume (hull S ∩ hull (project '' D)) = volume S := by
    refine le_antisymm ((measure_mono inter_subset_left).trans_eq (measure_hull S)) ?_
    exact he.ge.trans (measure_mono (subset_inter (hs.trans (subset_hull _)) (subset_hull _)))
  have hz : volume ((hull S ∩ hull S) \ hull (project '' D)) = 0 := by
    rw [inter_self]
    have h := measure_inter_add_sdiff (μ := volume) (hull S) (measurable_hull (project '' D))
    rw [hm, measure_hull] at h
    exact (ENNReal.eq_sub_of_add_eq hf ((add_comm _ _).trans h)).trans (tsub_self _)
  exact fun x ↦ hull_subset_closure hf D (trace_mono_ae hz (mem_hull x))

/-- The closure formula, preservation of outer measure and the density criterion. -/
theorem closure_outer_measure (hf : volume S ≠ ∞) :
    closure D = D ∪ (model S).trace (hull (project '' D)) ∧
    volume (project '' closure D) = volume (project '' D) ∧
    (Dense D ↔ volume (project '' D) = volume S) :=
  ⟨closure_eq D hf, measure_closure D hf, dense_iff D hf⟩

end TopologyByExample.MeasureInterval

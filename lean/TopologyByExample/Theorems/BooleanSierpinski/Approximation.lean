/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Join
import Mathlib.MeasureTheory.Measure.Continuity

/-!
# Approximating countable joins by finite unions

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

variable {A I : Type*} [MeasurableSpace A] {μ : Measure A}

/-- A countable union of measurable sets of finite total measure can
be covered up to any prescribed error by a finite subfamily. -/
theorem finite_approximation {D : Set I} (hd : D.Countable) (U : I → Set A)
    (hu : ∀ i, MeasurableSet (U i)) (hf : μ (⋃ i ∈ D, U i) ≠ ∞)
    {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ F : Finset I, μ ((⋃ i ∈ D, U i) \ ⋃ i ∈ F, U i) < ε := by
  classical
  have : Countable D := hd.to_subtype
  let W := ⋃ i ∈ D, U i
  have hw : MeasurableSet W := MeasurableSet.biUnion hd (fun i _ ↦ hu i)
  let E (F : Finset D) := W \ ⋃ i ∈ F, U i.val
  have hm (F) : MeasurableSet (E F) :=
    hw.diff (MeasurableSet.biUnion F.countable_toSet fun i _ ↦ hu i)
  have ha : Antitone E := by
    intro F G h x hx
    refine ⟨hx.1, fun he ↦ hx.2 ?_⟩
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp he
    exact mem_iUnion₂.mpr ⟨i, h hi, hm⟩
  have he : (⋂ F, E F) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (mem_iInter.mp hx ∅).1
    exact (mem_iInter.mp hx {⟨i, hi⟩}).2 (mem_iUnion₂.mpr
      ⟨⟨i, hi⟩, Finset.mem_singleton_self _, hm⟩)
  have ht := tendsto_measure_iInter_atTop (μ := μ) (fun F ↦ (hm F).nullMeasurableSet) ha
    ⟨∅, ne_top_of_le_ne_top hf (measure_mono sdiff_subset)⟩
  rw [he, measure_empty] at ht
  obtain ⟨F, hF⟩ := (ht.eventually (gt_mem_nhds hε)).exists
  refine ⟨F.image Subtype.val, lt_of_le_of_lt (measure_mono ?_) hF⟩
  intro x hx
  refine ⟨hx.1, fun he ↦ hx.2 ?_⟩
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp he
  exact mem_iUnion₂.mpr ⟨i.val, Finset.mem_image_of_mem _ hi, hm⟩

end TopologyByExample.BooleanSierpinski

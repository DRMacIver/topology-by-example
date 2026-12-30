/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Null
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Spaces.RealExtensions

/-!
# Category and cardinality for measure-algebra traces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

variable {S : Set ℝ} {D : Set (Space S)}

/-- In the refinement, meagreness is exactly nullity of the projection. -/
theorem meagre_iff (hf : volume S ≠ ∞) :
    IsMeagre D ↔ volume (project '' D) = 0 := by
  refine ⟨fun h ↦ ?_, fun h ↦ ((nowhereDense_iff hf).mpr h).isMeagre⟩
  obtain ⟨B, hn, hc, rfl⟩ := isMeagre_iff_eq_countable_union_isNowhereDense.mp h
  rw [sUnion_eq_biUnion, image_iUnion₂]
  exact (measure_biUnion_null_iff hc).mpr fun A ha ↦ null_of_nowhereDense hf (hn A ha)

/-- A meagre set cannot contain a nonempty open set. -/
theorem baire (hf : volume S ≠ ∞) : BaireSpace (Space S) := by
  refine baireSpace_iff_interior_iUnion_eq_empty.mpr fun f _ hn ↦ ?_
  have hz := (meagre_iff hf).mp (isMeagre_iUnion fun n ↦ (hn n).isMeagre)
  exact not_nonempty_iff_eq_empty.mp fun he ↦ positive_open hf isOpen_interior he
    (measure_mono_null (image_mono interior_subset) hz)

/-- The refinement has no isolated points. -/
theorem no_isolated (hf : volume S ≠ ∞) : ¬ HasIsolatedPoint (Space S) := by
  rintro ⟨⟨x, hx⟩⟩
  exact positive_open hf hx (singleton_nonempty _)
    (((countable_singleton x).image _).measure_zero _)

/-- A positive outer measure set gives uncountably many points. -/
theorem uncountable (h : volume S ≠ 0) : Uncountable (Space S) :=
  ⟨fun _ ↦ project_nonnull h ((countable_range _).measure_zero _)⟩

/-- In that case no countable set is dense. -/
theorem not_separable (h : volume S ≠ 0) : ¬ SeparableSpace (Space S) := by
  intro hs
  obtain ⟨A, hc, hd⟩ := exists_countable_dense (Space S)
  have hu := hd.closure_eq
  rw [(isClosed_of_null ((hc.image _).measure_zero _)).closure_eq] at hu
  have := uncountable h
  exact not_countable (countable_univ_iff.mp (hu ▸ hc))

/-- The refinement is submetrizable via its real coordinate. -/
theorem submetrizable (S : Set ℝ) : SubmetrizableSpace (Space S) :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_project project_injective

end TopologyByExample.BooleanSierpinski

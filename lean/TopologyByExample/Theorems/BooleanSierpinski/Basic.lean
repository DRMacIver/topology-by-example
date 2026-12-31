/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanTrace.Basic
public import TopologyByExample.Theorems.BooleanSierpinski.Scale
import Mathlib.Topology.Ultrafilter

/-!
# Clopen traces on a set of positive outer measure

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

open BooleanTrace

/-- A measurable hull of the chosen set. -/
def hull (S : Set ℝ) : Set ℝ := toMeasurable volume S

/-- Every point of the original set belongs to its hull. -/
theorem subset_hull (S : Set ℝ) : S ⊆ hull S := subset_toMeasurable _ _

/-- The hull is measurable. -/
theorem measurable_hull (S : Set ℝ) : MeasurableSet (hull S) := measurableSet_toMeasurable _ _

/-- The hull has exactly the original outer measure. -/
theorem measure_hull (S : Set ℝ) : volume (hull S) = volume S := measure_toMeasurable _

/-- Retain the points whose ultrafilters accept the hull. -/
def selected (S : Set ℝ) : Set ℝ := {x | x ∈ S ∧ hull S ∈ point x}

/-- All measurable sets can be used as tests for these points. -/
def model (S : Set ℝ) : BooleanTrace.System ℝ (selected S) where
  p x := point x.val
  good U := MeasurableSet U
  full := MeasurableSet.univ
  inter h k := h.inter k
  compl {U} hu := ⟨Uᶜ, hu.compl, fun _ ↦ Ultrafilter.compl_mem_iff_notMem⟩

/-- The selected points with the topology of clopen traces. -/
abbrev Space (S : Set ℝ) := (model S).Space

variable {S : Set ℝ}

/-- The real coordinate of a selected point. -/
def project (x : Space S) : ℝ := x.val.val

/-- The coordinate belongs to the original set. -/
theorem mem_base (x : Space S) : project x ∈ S := x.val.property.1

/-- The ultrafilter at each retained point accepts the common hull. -/
theorem mem_hull (x : Space S) : hull S ∈ point (project x) := x.val.property.2

/-- The coordinate map is injective. -/
theorem project_injective : Injective (project (S := S)) := by
  rintro ⟨x⟩ ⟨y⟩ h
  exact congrArg System.Space.mk (Subtype.ext h)

/-- A set can pass the ultrafilter test only in its ordinary closure. -/
theorem mem_closure {x : Space S} {U : Set ℝ} (h : x ∈ (model S).trace U) :
    project x ∈ closure U :=
  mem_closure_iff_ultrafilter.mpr ⟨point _, h, converges (project x)⟩

/-- The trace topology refines the ordinary subspace topology. -/
theorem continuous_project : Continuous (project (S := S)) := by
  refine continuous_def.mpr fun V hv ↦ (model S).isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨D, hd, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hx)
  exact ⟨D, hc.measurableSet, converges (project x) hd,
    fun _ h ↦ hs (hc.closure_subset (mem_closure h))⟩

instance : T2Space (Space S) :=
  T2Space.of_injective_continuous project_injective continuous_project

/-- Discarding points that did not accept the hull preserves positive
outer measure. -/
theorem project_nonnull (h : volume S ≠ 0) : volume (range (project (S := S))) ≠ 0 := by
  intro hz
  have hout : ∀ᵐ x ∂volume, x ∉ range (project (S := S)) :=
    ae_iff.mpr (by simpa only [not_not, ofPred_mem_eq] using hz)
  obtain ⟨x, hx, hm, ho⟩ := Measure.exists_mem_of_measure_ne_zero_of_ae h
    (ae_restrict_of_ae ((ae_mem (measurable_hull S)).and hout))
  exact ho ⟨⟨⟨x, hx, hm (subset_hull _ hx)⟩⟩, rfl⟩

/-- A measurable test supported on the hull has a nonempty trace
exactly when it has positive measure. -/
theorem trace_nonempty {U : Set ℝ} (hf : volume S ≠ ∞) (hu : MeasurableSet U)
    (hs : U ⊆ hull S) : ((model S).trace U).Nonempty ↔ volume U ≠ 0 := by
  refine ⟨fun ⟨x, hx⟩ ↦ nonnull (x := project x) hx, fun hn ↦ ?_⟩
  have he : volume (S ∩ U) ≠ 0 := by
    rw [← Measure.measure_toMeasurable_inter hu hf]
    change volume (hull S ∩ U) ≠ 0
    rw [inter_eq_self_of_subset_right hs]
    exact hn
  obtain ⟨x, ⟨hx, hU⟩, hm, hv⟩ := Measure.exists_mem_of_measure_ne_zero_of_ae he
    (ae_restrict_of_ae ((ae_mem (measurable_hull S)).and (ae_mem hu)))
  exact ⟨⟨⟨x, hx, hm (hs hU)⟩⟩, hv hU⟩

/-- Inclusion modulo null sets on the hull implies literal inclusion
of the corresponding traces. -/
theorem trace_mono_ae {U V : Set ℝ} (h : volume ((hull S ∩ U) \ V) = 0) :
    (model S).trace U ⊆ (model S).trace V := by
  intro x hx
  by_contra hn
  have hm : Vᶜ ∈ point (project x) := Ultrafilter.compl_mem_iff_notMem.mpr hn
  exact nonnull (inter_mem (inter_mem (mem_hull x) hx) hm) h

end TopologyByExample.BooleanSierpinski

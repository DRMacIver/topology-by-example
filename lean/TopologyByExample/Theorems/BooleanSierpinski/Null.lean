/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Basic
public import TopologyByExample.Theorems.BooleanSierpinski.Thin
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.DenseSets

/-!
# The meagre and null ideals in the trace topology

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

variable {S : Set ℝ} {D : Set (Space S)}

/-- Every set of points projecting to a null set is closed. -/
theorem isClosed_of_null (hz : volume (project '' D) = 0) : IsClosed D := by
  refine isOpen_compl_iff.mp ((model S).isOpen_iff.mpr fun x hx ↦ ?_)
  have hn : project x ∉ project '' D := fun ⟨y, hy, he⟩ ↦ hx (project_injective he ▸ hy)
  obtain ⟨U, ho, hs, ht⟩ := open_density_zero hz hn
  have hm : Uᶜ ∈ point (project x) := mem_point (by rw [compl_compl]; exact ht.mono_left scale_le)
  refine ⟨Uᶜ, ho.measurableSet.compl, hm, fun y hy hD ↦ ?_⟩
  have hmem : U ∈ point (project y) :=
    converges _ (ho.mem_nhds (hs (mem_image_of_mem _ hD)))
  exact Ultrafilter.compl_mem_iff_notMem.mp hy hmem

/-- The topology makes all countable sets closed. -/
theorem countableSetsClosed (S : Set ℝ) : CountableSetsClosed (Space S) :=
  ⟨fun _ hc ↦ isClosed_of_null ((hc.image project).measure_zero volume)⟩

private theorem exists_mem_trace {V : Set ℝ} (hv : MeasurableSet V)
    (hp : volume ((project '' D) ∩ V) ≠ 0) : ((model S).trace V ∩ D).Nonempty := by
  obtain ⟨_, ⟨⟨y, hy, rfl⟩, hm⟩, ha⟩ := Measure.exists_mem_of_measure_ne_zero_of_ae hp
    (ae_restrict_of_ae (ae_mem hv))
  exact ⟨y, ha hm, hy⟩

/-- The trace of the measurable hull of the projection of a set
lies inside its closure. -/
theorem hull_subset_closure (hf : volume S ≠ ∞) (D : Set (Space S)) :
    (model S).trace (hull (project '' D)) ⊆ closure D := by
  have hs : project '' D ⊆ S := image_subset_iff.mpr fun x _ ↦ mem_base x
  have hd : volume (project '' D) ≠ ∞ := ne_top_of_le_ne_top hf (measure_mono hs)
  intro x hx
  refine (model S).mem_closure_iff.mpr fun V hv hy ↦ exists_mem_trace hv ?_
  change MeasurableSet V at hv
  rw [← Measure.measure_toMeasurable_inter hv hd]
  exact nonnull (x := project x) (inter_mem hx hy)

/-- A nowhere dense set projects to a null set. -/
theorem null_of_nowhereDense (hf : volume S ≠ ∞) (hd : IsNowhereDense D) :
    volume (project '' D) = 0 := by
  by_contra hn
  have h : volume ((project '' D) ∩ hull (project '' D)) ≠ 0 := by
    rwa [inter_eq_self_of_subset_left (subset_hull _)]
  obtain ⟨x, hx, _⟩ := exists_mem_trace (measurable_hull _) h
  have hm := interior_maximal (hull_subset_closure hf D)
    ((model S).isOpen_trace (measurable_hull _)) hx
  rw [hd] at hm
  exact hm

/-- Every nonempty open set projects to a set of positive outer measure. -/
theorem positive_open (hf : volume S ≠ ∞) (ho : IsOpen D) (hn : D.Nonempty) :
    volume (project '' D) ≠ 0 := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨V, hv, hm, hs⟩ := (model S).isOpen_iff.mp ho _ hx
  have hV : MeasurableSet V := hv
  have hp : volume (S ∩ V) ≠ 0 := by
    rw [← Measure.measure_toMeasurable_inter hV hf]
    exact nonnull (inter_mem (mem_hull x) hm)
  intro hz
  have hout : ∀ᵐ y ∂volume, y ∉ project '' D :=
    ae_iff.mpr (by simpa only [not_not, ofPred_mem_eq] using hz)
  obtain ⟨y, ⟨hy, ht⟩, hu, hv', hy'⟩ := Measure.exists_mem_of_measure_ne_zero_of_ae hp
    (ae_restrict_of_ae ((ae_mem (measurable_hull S)).and ((ae_mem hV).and hout)))
  exact hy' ⟨⟨⟨y, hy, hu (subset_hull _ hy)⟩⟩, hs (hv' ht), rfl⟩

/-- In the refinement the nowhere dense sets are exactly those with
null projection. -/
theorem nowhereDense_iff (hf : volume S ≠ ∞) :
    IsNowhereDense D ↔ volume (project '' D) = 0 := by
  refine ⟨null_of_nowhereDense hf, fun hz ↦ ?_⟩
  rw [IsNowhereDense, (isClosed_of_null hz).closure_eq]
  exact not_nonempty_iff_eq_empty.mp fun hh ↦ positive_open hf isOpen_interior hh
    (measure_mono_null (image_mono interior_subset) hz)

/-- All nowhere dense sets are closed. -/
theorem nodec (hf : volume S ≠ ∞) : NodecSpace (Space S) :=
  fun _ hn ↦ isClosed_of_null (null_of_nowhereDense hf hn)

end TopologyByExample.BooleanSierpinski

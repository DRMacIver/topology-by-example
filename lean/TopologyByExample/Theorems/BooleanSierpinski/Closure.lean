/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Basic
public import TopologyByExample.Theorems.BooleanSierpinski.Join

/-!
# Computing closures by countable measurable joins

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

variable {S : Set ℝ}

/-- A family of basic open sets has a closure represented by a single
measurable test, formed using only countably many members. -/
theorem closure_union (hf : volume S ≠ ∞) {I : Type*} (U : I → Set ℝ)
    (hu : ∀ i, MeasurableSet (U i)) :
    ∃ D : Set I, D.Countable ∧
      closure (⋃ i, (model S).trace (U i)) =
        (model S).trace (⋃ i ∈ D, hull S ∩ U i) := by
  let M := fun i ↦ hull S ∩ U i
  have hm (i) : MeasurableSet (M i) := (measurable_hull _).inter (hu i)
  have hfin : volume (hull S) ≠ ∞ := (measure_hull S).trans_ne hf
  obtain ⟨D, hd, ha⟩ := countable_join hfin M hm (fun _ ↦ inter_subset_left)
  let W := ⋃ i ∈ D, M i
  have hw : MeasurableSet W := MeasurableSet.biUnion hd (fun i _ ↦ hm i)
  refine ⟨D, hd, Subset.antisymm (closure_minimal
    (iUnion_subset fun i ↦ trace_mono_ae (ha i)) ((model S).isClopen_trace hw).1) ?_⟩
  intro x hx
  refine (model S).mem_closure_iff.mpr fun V hv hy ↦ ?_
  have hn : volume (V ∩ W) ≠ 0 := nonnull (x := project x) (inter_mem hy hx)
  unfold W at hn
  rw [inter_iUnion₂, Ne, measure_biUnion_null_iff hd] at hn
  push Not at hn
  obtain ⟨i, _, hi⟩ := hn
  obtain ⟨y, hy⟩ := (trace_nonempty hf (MeasurableSet.inter hv (hm i))
    (inter_subset_right.trans inter_subset_left)).mpr hi
  rw [(model S).trace_inter, (model S).trace_inter] at hy
  exact ⟨y, hy.1, mem_iUnion.mpr ⟨i, hy.2.2⟩⟩

/-- The refinement on a set of finite outer measure is extremally disconnected. -/
theorem extremallyDisconnected (hf : volume S ≠ ∞) : ExtremallyDisconnected (Space S) := by
  apply (model S).extremallyDisconnected
  intro B hb
  obtain ⟨D, hd, he⟩ := closure_union hf (fun i : B ↦ i.val) (fun i ↦ hb _ i.property)
  refine ⟨_, MeasurableSet.biUnion hd (fun i _ ↦
    (measurable_hull S).inter (show MeasurableSet i.val from hb _ i.property)), ?_⟩
  rw [iUnion_subtype] at he
  exact he

/-- The measure refinement is zero-dimensional and extremally disconnected, and
closures of unions of traces are traces of countable unions. -/
theorem refinement_closures (hf : volume S ≠ ∞) :
    (∀ (I : Type*) (U : I → Set ℝ), (∀ i, MeasurableSet (U i)) →
      ∃ D : Set I, D.Countable ∧ closure (⋃ i, (model S).trace (U i)) =
        (model S).trace (⋃ i ∈ D, hull S ∩ U i)) ∧
      ZeroDimensionalSpace (Space S) ∧ ExtremallyDisconnected (Space S) :=
  ⟨fun _ U hu ↦ closure_union hf U hu, inferInstance, extremallyDisconnected hf⟩

end TopologyByExample.BooleanSierpinski

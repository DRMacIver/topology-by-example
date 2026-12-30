/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Basic
import Mathlib.Topology.Instances.ENNReal.Lemmas
import Mathlib.Topology.Order.IsLUB

/-!
# Countable joins modulo null sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

variable {A I : Type*} [MeasurableSpace A] {μ : Measure A}

/-- In a region of finite measure, a family of measurable sets has a
countable subfamily whose union contains every member modulo null sets. -/
theorem countable_join {K : Set A} (hK : μ K ≠ ∞) (U : I → Set A)
    (hU : ∀ i, MeasurableSet (U i)) (hs : ∀ i, U i ⊆ K) :
    ∃ D : Set I, D.Countable ∧ ∀ i, μ (U i \ ⋃ j ∈ D, U j) = 0 := by
  classical
  let unionOf (D : Set I) := ⋃ i ∈ D, U i
  let M := {m : ℝ≥0∞ | ∃ D : Set I, D.Countable ∧ μ (unionOf D) = m}
  have hn : M.Nonempty := ⟨_, ∅, countable_empty, rfl⟩
  obtain ⟨u, _, hu, hm⟩ := exists_seq_tendsto_sSup hn (OrderTop.bddAbove M)
  choose D hd he using hm
  let E := ⋃ k, D k
  have hc : E.Countable := countable_iUnion hd
  have hmax : sSup M ≤ μ (unionOf E) := by
    apply le_of_tendsto hu
    refine Eventually.of_forall fun k ↦ ?_
    rw [← he k]
    exact measure_mono (iUnion₂_mono' fun i hi ↦ ⟨i, mem_iUnion.mpr ⟨k, hi⟩, Subset.rfl⟩)
  have hfin : μ (unionOf E) ≠ ∞ :=
    ne_top_of_le_ne_top hK (measure_mono (iUnion₂_subset fun i _ ↦ hs i))
  have hmeas : MeasurableSet (unionOf E) := MeasurableSet.biUnion hc (fun i _ ↦ hU i)
  refine ⟨E, hc, fun i ↦ ?_⟩
  have hm' : μ (U i ∪ unionOf E) ∈ M := by
    refine ⟨insert i E, hc.insert _, ?_⟩
    simp [unionOf]
  exact (measure_sdiff' (U i) hmeas.nullMeasurableSet hfin).trans
    (tsub_eq_zero_of_le ((le_sSup hm').trans hmax))

end TopologyByExample.BooleanSierpinski

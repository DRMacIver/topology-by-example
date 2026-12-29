/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import TopologyByExample.Theorems.SparseTwin009
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Small separating families in countably compact sequential spaces

An eventual upper bound diagonalizes a double sequence in every coordinate at
once. A convergent subsequence of the diagonal must have the prescribed limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

/-- A countably compact sequential space admitting fewer than `𝔟` separating real-valued
continuous functions is Fréchet–Urysohn. -/
public theorem frechet_of_separating {X ι : Type} [TopologicalSpace X] [SequentialSpace X]
    [CountablyCompactSpace X] (hi : #ι < CardinalCharacteristics.boundingNumber)
    (f : ι → X → ℝ) (hf : ∀ i, Continuous (f i))
    (hs : ∀ x y, (∀ i, f i x = f i y) → x = y) : FrechetUrysohnSpace X := by
  refine ⟨fun S ↦ closure_minimal subset_seqClosure (IsSeqClosed.isClosed ?_)⟩
  intro s x hsS hsx
  choose t htS ht using hsS
  have aux (i : ι) (n : ℕ) : ∃ k, ∀ m ≥ k, dist (f i (t n m)) (f i (s n)) <
      1 / ((n : ℝ) + 1) := by
    exact eventually_atTop.1 (Metric.tendsto_nhds.1
      (((hf i).tendsto _).comp (ht n)) _ (by positivity))
  choose r hr using aux
  obtain ⟨g, hg⟩ := CardinalCharacteristics.isEventuallyBounded_of_cardinal_lt
    (F := range r) (mk_range_le.trans_lt hi)
  let u := fun n ↦ t n (g n)
  have hu (i : ι) : Tendsto (f i ∘ u) atTop (𝓝 (f i x)) := by
    apply (((hf i).tendsto _).comp hsx).congr_dist
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
      tendsto_one_div_add_atTop_nhds_zero_nat (.of_forall fun _ ↦ dist_nonneg) ?_
    filter_upwards [hg _ (mem_range_self i)] with n hn
    exact (dist_comm _ _).trans_le (hr i n _ hn).le
  obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq u
  have hyx : y = x := hs y x fun i ↦ tendsto_nhds_unique
    (((hf i).tendsto _).comp hy) ((hu i).comp hφ.tendsto_atTop)
  exact ⟨u ∘ φ, fun n ↦ htS _ _, hyx ▸ hy⟩

end TopologyByExample.OpenProblems.Resolved.FrechetGroups

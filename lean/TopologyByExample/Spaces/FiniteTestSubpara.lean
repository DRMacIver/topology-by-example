/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestRefinement
public import TopologyByExample.Theorems.Refinements

/-!
# Subparacompactness of finite test spaces

Advance all the height thresholds at once. Each row is eventually
covered by its singleton alone.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

theorem subparacompact : SubparacompactSpace D.Space := by
  refine ⟨fun U hu hc ↦ ?_⟩
  obtain ⟨h, k, he⟩ := D.refine_cover hu hc fun _ ↦ ∅
  let P (n) (y) := D.patch y (h y) (max n (k y))
  refine ⟨fun n ↦ D.fill (P n), fun n ↦ ?_, ?_⟩
  · have le (y) : ∃ u ∈ U, P n y ⊆ u := by
      obtain ⟨u, hu', hs⟩ := (he y).2.2
      exact ⟨u, hu', (D.patch_mono _ (Finset.Subset.refl _) (le_max_right _ _)).trans hs⟩
    obtain ⟨ho, hc', hr⟩ := D.fill_cover hc (P := P n)
      (fun y ↦ D.patch_open _ _ _) (fun y ↦ D.mem_patch _ _ _) le
    exact ⟨ho, hc', hr⟩
  rintro (y | r)
  · have eq (V : Set D.Space) (hv : V ∈ D.fill (P 0)) (hy : tip y ∈ V) : V = P 0 y := by
      rcases hv with ⟨z, rfl⟩ | ⟨x, hx, rfl⟩
      · exact congrArg _ (show y = z from hy).symm
      exact (hx ((show tip y = x from hy) ▸ mem_iUnion.mpr ⟨y, D.mem_patch _ _ _⟩)).elim
    exact ⟨0, fun V hV W hW ↦ (eq V hV.1 hV.2).trans (eq W hW.1 hW.2).symm⟩
  have eq (V : Set D.Space) (hv : V ∈ D.fill (P (r.height + 1))) (hy : row r ∈ V) :
      V = {row r} := by
    rcases hv with ⟨z, rfl⟩ | ⟨x, hx, rfl⟩
    · exact (Nat.not_succ_le_self _ (le_trans (le_max_left _ _) hy.1)).elim
    exact congrArg singleton (show row r = x from hy).symm
  exact ⟨r.height + 1, fun V hV W hW ↦ (eq V hV.1 hV.2).trans (eq W hW.1 hW.2).symm⟩

end TopologyByExample.FiniteTests.Data

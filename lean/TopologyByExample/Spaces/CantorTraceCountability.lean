/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorTraceRefinement

/-!
# Neighbourhood bases in a refined Cantor space

Traces of a countable base, enlarged by the chosen point, give a
countable local base in the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CantorTraceRefinement

open Space

/-- A countable local base is retained by the refinement. -/
theorem firstCountable : FirstCountableTopology Space where
  nhds_generated_countable x := by
    obtain ⟨U, ho, hb⟩ := (nhds_basis_opens x.val).exists_antitone_subbasis
    let V (n : ℕ) := insert x (val ⁻¹' (U n ∩ D))
    have hv (n : ℕ) : IsOpen (V n) := by
      intro y hy
      refine ⟨U n, (ho n).2, ?_, subset_insert _ _⟩
      rcases hy with rfl | hy
      · exact (ho n).1
      exact hy.1
    have hh : (𝓝 x).HasBasis (fun _ ↦ True) V := by
      refine hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩
      · obtain ⟨A, hs, ha, hx⟩ := mem_nhds_iff.mp hw
        obtain ⟨B, hB, hxB, ht⟩ := ha x hx
        obtain ⟨i, -, hi⟩ := hb.toHasBasis.mem_iff.mp (hB.mem_nhds hxB)
        exact ⟨i, trivial, (insert_subset hx
          ((preimage_mono (inter_subset_inter hi Subset.rfl)).trans ht)).trans hs⟩
      rintro ⟨i, -, hi⟩
      exact mem_of_superset ((hv i).mem_nhds (mem_insert _ _)) hi
    exact hh.isCountablyGenerated

end TopologyByExample.CantorTraceRefinement

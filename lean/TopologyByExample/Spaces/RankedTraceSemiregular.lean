/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceEnvelope

/-!
# Regular open subsets recover the real topology

Every nonempty ordinary open part of a refined patch belongs to its closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem within_closure {U E : Set ℝ} (hu : IsOpen U) (he : Deleted r E) :
    out ⁻¹' U ⊆ closure (out (r := r) ⁻¹' (U \ E)) := by
  intro x hx
  have h : (upper r).symm x ∈
      closure (IdealRefinement.toBase (J := nowhereDenseIdeal ℝ) ⁻¹' (U \ E)) := by
    rw [NowhereDenseRefinement.codense.closure_diff hu he.nowhere]
    exact subset_closure hx
  exact (upper_continuous r).closure_preimage_subset (out ⁻¹' (U \ E))
    (a := (upper r).symm x) h

theorem old_regular_open {W : Set (Space r)} (h : IsRegularOpen W) :
    IsOpen (out.symm ⁻¹' W) := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hux, E, he, -, hs⟩ := open_iff.mp h.isOpen _ hx
  have ht : out ⁻¹' U ⊆ W := by
    rw [← show interior (closure W) = W from h]
    exact interior_maximal ((within_closure hu he).trans (closure_mono hs))
      (hu.preimage continuous_out)
  exact ⟨U, fun y hy ↦ ht (a := out.symm y) hy, hu, hux⟩

theorem continuous_inv [h : SemiregularSpace (Space r)] :
    Continuous (out.symm : ℝ → Space r) := by
  refine continuous_def.mpr fun W hw ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨V, hv, hxv, hs⟩ := h.isTopologicalBasis.mem_nhds_iff.mp (hw.mem_nhds hx)
  exact ⟨_, preimage_mono hs, old_regular_open hv, hxv⟩

end TopologyByExample.RankedTrace

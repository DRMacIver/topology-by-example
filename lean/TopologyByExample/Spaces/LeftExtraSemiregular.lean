/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionNonregular
public import TopologyByExample.Theorems.GridProperties

/-!
# Thin deletions prevent semiregularity

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

variable {I : Rule}

theorem not_semiregular (hi : Thin I) : ¬SemiregularSpace (Line I) := by
  intro h
  let x : Line I := ⟨0⟩
  obtain ⟨u, -, hu, ht⟩ := exists_seq_strictMono_tendsto x.val
  have hf := sequence_hole I hu ht
  obtain ⟨V, hv, hx, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show x ∈ val ⁻¹' (univ \ range u) from ⟨mem_univ _, hf.avoids⟩)
    (basic isOpen_univ hf)
  have ho := h.isTopologicalBasis.isOpen hv
  obtain ⟨U, hU, he⟩ := closed_neighbourhood hi isClosed_closure
    (mem_of_superset (ho.mem_nhds hx) subset_closure)
  obtain ⟨n, hn⟩ := (ht.eventually_mem (interior_mem_nhds.mpr hU)).exists
  have ha : (⟨u n⟩ : Line I) ∈ interior (closure V) :=
    (isOpen_interior.preimage continuous_val).subset_interior_iff.mpr
      ((preimage_mono interior_subset).trans he) hn
  rw [show interior (closure V) = V from hv] at ha
  exact (hs ha).2 (mem_range_self n)

end TopologyByExample.LeftDeletion.Line

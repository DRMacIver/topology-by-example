/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinRealcompactCoverRefinement
public import TopologyByExample.Spaces.RudinOrdinalIndex

/-!
# Disjoint open refinements in Rudin's realcompactification

The unrestricted endpoints allow the local rank-refinement scheme to be applied
to every open cover. Refinement through the countable ordinals supplies an open
partition subordinate to the cover, which proves paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

/-- Every countable collection of countable ordinal stages has a strict upper bound. -/
theorem countable_stages_bounded (a : ℕ → Index 0) : ∃ b, ∀ n, a n < b :=
  exists_index_above (n := 0) (by simp) a

/-- Every open cover admits an open partition subordinate to it. -/
theorem exists_open_partition_refinement {ι : Type*} (cover : ι → Set Space)
    (hcover : ∀ x : Space, ∃ i, x ∈ cover i) (hopen : ∀ i, IsOpen (cover i)) :
    ∃ p : OrdinalOpenRefinement.OpenPartition Space, ∀ x, ∃ i, p.cell x ⊆ cover i := by
  let D := coverData cover hcover hopen
  let p := OrdinalOpenRefinement.goodPartition D countable_stages_bounded
  exact ⟨p, OrdinalOpenRefinement.goodPartition_good D countable_stages_bounded⟩

instance : ParacompactSpace Space where
  locallyFinite_refinement ι cover hopen hcover := by
    obtain ⟨p, hp⟩ := exists_open_partition_refinement cover
      (iUnion_eq_univ_iff.1 hcover) hopen
    refine ⟨range p.cell, (fun U ↦ U.val), ?_, p.iUnion_cells, p.locallyFinite_cells, ?_⟩
    · rintro ⟨U, x, rfl⟩
      exact p.isOpen x
    · rintro ⟨U, x, rfl⟩
      exact hp x

end TopologyByExample.RudinRealcompactification

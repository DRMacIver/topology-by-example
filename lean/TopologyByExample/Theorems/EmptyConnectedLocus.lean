/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedNeighbourhoodLocus

/-!
# Nowhere locally connected subspaces

No subspace having empty open locally connected locus can
contain an open patch of a locally connected ambient space.
We state this intrinsically using embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A space without nonempty locally connected open subsets has
empty interior in every locally connected space containing it. -/
theorem interior_range_eq_empty_of_openLocallyConnectedLocus [LocallyConnectedSpace Y]
    {f : X → Y} (hf : IsEmbedding f) (he : openLocallyConnectedLocus X = ∅) :
    interior (range f) = ∅ := by
  let U := f ⁻¹' interior (range f)
  have ho : IsOpen U := isOpen_interior.preimage hf.continuous
  have hi : IsOpenEmbedding (fun x : U ↦ f x.val) := by
    refine ⟨hf.comp IsEmbedding.subtypeVal, ?_⟩
    have hr : range (fun x : U ↦ f x.val) = interior (range f) := by
      rw [show (fun x : U ↦ f x.val) = f ∘ Subtype.val from rfl, range_comp, Subtype.range_val]
      exact image_preimage_eq_of_subset interior_subset
    rw [hr]
    exact isOpen_interior
  have hu := (locallyConnectedSpace_iff_subset_openLocallyConnectedLocus ho).mp
    hi.locallyConnectedSpace
  rw [he] at hu
  apply eq_empty_of_forall_notMem
  intro y hy
  obtain ⟨x, rfl⟩ := interior_subset hy
  exact hu (show x ∈ U from hy)

/-- The subspace formulation of the same obstruction. -/
theorem interior_eq_empty_of_openLocallyConnectedLocus [LocallyConnectedSpace Y] {S : Set Y}
    (he : openLocallyConnectedLocus S = ∅) : interior S = ∅ := by
  simpa only [Subtype.range_val] using
    interior_range_eq_empty_of_openLocallyConnectedLocus IsEmbedding.subtypeVal he

end TopologyByExample

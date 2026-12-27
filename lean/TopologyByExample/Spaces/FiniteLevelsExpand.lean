/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsEdges
public import TopologyByExample.Theorems.Collectionwise

/-!
# The failure of simultaneous separation of vertices

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Edges

variable {D X : Type} [TopologicalSpace X] (E : Edges D X)

theorem closed_range : IsClosed (range E.v) := by
  simpa using E.closed univ

theorem discrete : IsDiscrete (range E.v) := by
  refine isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S hs ↦
    ⟨_, E.closed (E.v ⁻¹' S), ?_⟩
  rw [image_preimage_eq_of_subset hs, inter_eq_left.mpr hs]

include E in
theorem not_collectionwise [Uncountable D] : ¬CollectionwiseHausdorffSpace X := by
  intro h
  obtain ⟨U, ho, hu, hd⟩ := h.expand _ E.closed_range E.discrete
  let v : D → range E.v := fun i ↦ ⟨E.v i, mem_range_self _⟩
  let f := Infinite.natEmbedding D
  have hbad (i : D) : {j | E.pair i j ∉ U (v i)}.Finite :=
    E.near i _ (ho _) (hu (v i))
  obtain ⟨j, _, hj⟩ := not_subset.mp fun h ↦ not_countable_univ
    (((countable_range f).union
      (countable_iUnion fun n ↦ (hbad (f n)).countable)).mono h)
  obtain ⟨h1, h2⟩ := not_or.mp hj
  obtain ⟨i, hi, hi'⟩ := (infinite_range_of_injective f.injective).exists_notMem_finite (hbad j)
  have hne : v i ≠ v j := fun he ↦ h1 (E.inj (congrArg Subtype.val he) ▸ hi)
  have hj' : E.pair j i ∈ U (v j) := not_not.mp hi'
  refine disjoint_left.mp (hd hne) ?_ hj'
  rw [E.symm]
  obtain ⟨n, rfl⟩ := hi
  exact of_not_not fun hn ↦ h2 (mem_iUnion.mpr ⟨n, hn⟩)

end Edges

end TopologyByExample.FiniteLevels

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Separation.Regular

/-!
# Extending partitions from a closed subspace

In a completely normal space the two sides of a relative partition can
be enlarged to disjoint open sides while also including the prescribed
closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Dimension

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {e : Y → X}
  {A B : Set X} {U V : Set Y}

theorem separated_sides (he : IsClosedEmbedding e) (ha : IsClosed A) (hd : Disjoint A B)
    (hv : IsOpen V) (huv : Disjoint U V) (hu : e ⁻¹' A ⊆ U) (hb : e ⁻¹' B ⊆ V) :
    Disjoint (closure (A ∪ e '' U)) (B ∪ e '' V) := by
  have hs : closure (A ∪ e '' U) ⊆ A ∪ e '' Vᶜ :=
    closure_minimal (union_subset_union Subset.rfl (image_mono (disjoint_left.mp huv)))
      (ha.union (he.isClosedMap _ hv.isClosed_compl))
  apply Disjoint.mono_left hs
  apply disjoint_left.mpr
  rintro x (hx | ⟨y, hy, rfl⟩) (hx' | ⟨z, hz, h⟩)
  · exact disjoint_left.mp hd hx hx'
  · exact disjoint_left.mp huv (hu (show e z ∈ A from h.symm ▸ hx)) hz
  · exact hy (hb hx')
  · exact hy (he.injective h ▸ hz)

theorem extend_partition [CompletelyNormalSpace X] (he : IsClosedEmbedding e)
    (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B)
    {S : Set Y} (hs : IsPartitionBetween S (e ⁻¹' A) (e ⁻¹' B)) :
    ∃ T, IsPartitionBetween T A B ∧ e ⁻¹' T ⊆ S := by
  obtain ⟨_, U, V, hU, hV, huv, hau, hbv, h⟩ := hs
  obtain ⟨P, Q, hp, hq, hu, hv, hpq⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal (separated_sides he ha hd hV huv hau hbv)
      (separated_sides he hb hd.symm hU huv.symm hbv hau).symm)
  refine ⟨(P ∪ Q)ᶜ, ⟨(hp.union hq).isClosed_compl, P, Q, hp, hq, hpq,
    subset_union_left.trans hu, subset_union_left.trans hv, (compl_compl _).symm⟩,
    fun y hy ↦ Classical.byContradiction fun hn ↦ hy ?_⟩
  have hm : y ∈ U ∪ V := h.symm ▸ (show y ∈ Sᶜ from hn)
  exact hm.elim (fun h ↦ Or.inl (hu (.inr (mem_image_of_mem _ h))))
    (fun h ↦ Or.inr (hv (.inr (mem_image_of_mem _ h))))

end Dimension

end TopologyByExample.WeakProduct

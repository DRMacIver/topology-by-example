/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierCircle
import TopologyByExample.Theorems.PlaneTopology.FrontierInversion

/-!
# Components after deleting a set with empty interior from a Jordan curve

A dense subspace of a locally connected space meets each component. This
lets us pass from the count for a finite set of punctures to the count for
any nonempty set of punctures with empty relative interior. We use extended
natural cardinalities, so both counts are infinite when there are infinitely
many punctures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TauCeti Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {A B C D : Set X}

/-- A dense subspace of a locally connected space has at least as many
components as the whole space, with infinite counts identified. -/
theorem encard_connectedComponentIn_le_of_dense [LocallyConnectedSpace B]
    (hs : A ⊆ B) (hd : B ⊆ closure A) :
    (connectedComponentIn B '' B).encard ≤ (connectedComponentIn A '' A).encard := by
  let f := fun S : Set X ↦ ⋃ x ∈ S, connectedComponentIn B x
  refine le_trans (encard_mono ?_) (encard_image_le f (connectedComponentIn A '' A))
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp
    (isOpen_connectedComponent (x := (⟨x, hx⟩ : B)))
  have hxu : x ∈ U := show (⟨x, hx⟩ : B) ∈ Subtype.val ⁻¹' U by
    rw [he]
    exact mem_connectedComponent
  obtain ⟨y, hyu, hya⟩ := mem_closure_iff.mp (hd hx) U hu hxu
  have hy : y ∈ connectedComponentIn B x := by
    rw [connectedComponentIn_eq_image hx, ← he]
    exact ⟨⟨y, hs hya⟩, hyu, rfl⟩
  refine ⟨_, mem_image_of_mem _ hya, ?_⟩
  rw [connectedComponentIn_eq hy]
  exact Subset.antisymm (iUnion₂_subset fun z hz ↦
    (connectedComponentIn_eq (connectedComponentIn_mono y hs hz)).ge)
    (subset_iUnion₂_of_subset y (mem_connectedComponentIn hya) Subset.rfl)

/-- A nonempty subset of a Jordan curve with empty relative interior
leaves as many connected components as the number of points removed.
Either number may be infinite. -/
theorem encard_connectedComponentIn_sdiff_of_isJordanCurve [T1Space X]
    (hj : IsJordanCurve C) (hne : (C ∩ D).Nonempty) (hd : C ⊆ closure (C \ D)) :
    (connectedComponentIn (C \ D) '' (C \ D)).encard = (C ∩ D).encard := by
  rcases (C ∩ D).finite_or_infinite with hf | hi
  · have he : C \ (C ∩ D) = C \ D := by
      exact Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, fun hd ↦ h.2 ⟨h.1, hd⟩⟩, fun h ↦
        ⟨h.1, fun hd ↦ h.2 hd.2⟩⟩
    rw [← he, encard_connectedComponentIn_sdiff_of_isJordanCurve_finite hj hf
      inter_subset_left hne]
  rw [hi.encard_eq, encard_eq_top_iff]
  intro hfin
  obtain ⟨n, hn⟩ := hfin.exists_encard_eq_coe
  obtain ⟨T, hT, ht, htn⟩ := hi.exists_subset_ncard_eq (n + 1)
  have hneT : T.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.mp h, ncard_empty] at htn
    exact Nat.succ_ne_zero _ htn.symm
  have : LocallyConnectedSpace C := hj.locallyConnectedSpace
  have : LocallyConnectedSpace ↥(C \ T) :=
    (isOpenEmbedding_inclusion_sdiff_closed ht.isClosed).locallyConnectedSpace
  have hle := encard_connectedComponentIn_le_of_dense
    (sdiff_subset_sdiff_right (hT.trans inter_subset_right) : C \ D ⊆ C \ T)
    (sdiff_subset.trans hd)
  rw [encard_connectedComponentIn_sdiff_of_isJordanCurve_finite hj ht
      (hT.trans inter_subset_left) hneT, ← ht.cast_ncard_eq, htn, hn] at hle
  exact Nat.not_succ_le_self n (Nat.cast_le.mp hle)

end TopologyByExample

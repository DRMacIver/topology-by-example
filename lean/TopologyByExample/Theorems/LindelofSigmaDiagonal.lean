/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigmaProducts

/-!
# Converting compact networks into point networks

A family separating points by closures, together with a network
modulo compact sets, gives a network for the space. In a Hausdorff
space a Lindelöf deleted square provides a countable separating family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Countably many disjoint-factor rectangles cover a Lindelöf deleted
square in a Hausdorff space. The first factors separate by closures. -/
theorem exists_separating_of_lindelof_deleted_square [T2Space X]
    (h : IsLindelof (diagonal X)ᶜ) :
    ∃ S : Set (Set X), S.Countable ∧ (∀ U ∈ S, IsOpen U) ∧
      ∀ x y : X, x ≠ y → ∃ U ∈ S, x ∈ U ∧ y ∉ closure U := by
  let T := (diagonal X)ᶜ
  choose U V hu hv hx hy hd using fun z : T ↦
    t2_separation (show z.val.1 ≠ z.val.2 from z.property)
  obtain ⟨I, hi, hc⟩ := h.elim_countable_subcover (fun z ↦ U z ×ˢ V z)
    (fun z ↦ (hu z).prod (hv z)) (fun z hz ↦
      mem_iUnion.mpr ⟨⟨z, hz⟩, hx ⟨z, hz⟩, hy ⟨z, hz⟩⟩)
  refine ⟨U '' I, hi.image _, forall_mem_image.mpr (fun z _ ↦ hu z), fun x y he ↦ ?_⟩
  obtain ⟨z, hz, hm, hm'⟩ := mem_iUnion₂.mp (hc (show (x, y) ∈ T from he))
  exact ⟨_, mem_image_of_mem U hz, hm, fun h' ↦
    Set.disjoint_left.mp ((hd z).closure_left (hv z)) h' hm'⟩

/-- Deleting a Gδ diagonal leaves a countable union of closed subspaces. -/
theorem lindelof_deleted_square (h : LindelofSquare X) (hd : IsGδ (diagonal X)) :
    IsLindelof (diagonal X)ᶜ := by
  obtain ⟨G, ho, hc, he⟩ := hd
  rw [he, compl_sInter]
  have : LindelofSpace (X × X) := h
  exact (hc.image _).isLindelof_sUnion (forall_mem_image.mpr fun U hu ↦
    (ho _ hu).isClosed_compl.isLindelof)

namespace LindelofSigma

open Cardinals

/-- Intersect each member of a countable network modulo compact sets
with finite intersections of sets from a given separating family. -/
theorem exists_network (h : LindelofSigma X) {S : Set (Set X)}
    (hs : ∀ x y : X, x ≠ y → ∃ U ∈ S, x ∈ U ∧ y ∉ closure U) :
    ∃ N : Set (Set X), N.Countable ∧ IsNetwork
      ((fun p : Set X × Set (Set X) ↦ p.1 ∩ ⋂₀ p.2) ''
        (N ×ˢ {F : Set (Set X) | F.Finite ∧ F ⊆ S})) := by
  obtain ⟨N, hn, h⟩ := h
  refine ⟨N, hn, fun x U ho hx ↦ ?_⟩
  obtain ⟨K, hxk, hk, hK⟩ := h x
  let B := {V ∈ S | x ∈ V}
  let W := fun V : B ↦ (closure (V : Set X))ᶜ
  have hc : K \ U ⊆ ⋃ V : B, W V := by
    intro y hy
    obtain ⟨V, hv, hV, h'⟩ := hs x y (by rintro rfl; exact hy.2 hx)
    exact mem_iUnion.mpr ⟨⟨V, hv, hV⟩, h'⟩
  obtain ⟨I, hi⟩ := (hk.diff ho).elim_finite_subcover W
    (fun _ ↦ isClosed_closure.isOpen_compl) hc
  have hv : IsOpen (⋃ V ∈ I, W V) := isOpen_biUnion fun _ _ ↦ isClosed_closure.isOpen_compl
  obtain ⟨A, ha, hka, hav⟩ := hK _ ((ho.union hv).mem_nhdsSet.mpr (by
    intro y hy
    exact or_iff_not_imp_left.mpr (fun h' ↦ hi ⟨hy, h'⟩)))
  let F := Subtype.val '' (I : Set B)
  have hf : F ⊆ S := image_subset_iff.mpr fun V _ ↦ V.property.1
  refine ⟨_, ⟨(A, F), ⟨ha, I.finite_toSet.image _, hf⟩, rfl⟩, ⟨hka hxk, ?_⟩,
    fun y hy ↦ ?_⟩
  · refine mem_sInter.mpr ?_
    rintro _ ⟨V, _, rfl⟩
    exact V.property.2
  rcases hav hy.1 with h' | h'
  · exact h'
  obtain ⟨V, hV, hm⟩ := mem_iUnion₂.mp h'
  exact (hm (subset_closure (mem_sInter.mp hy.2 _ (mem_image_of_mem Subtype.val hV)))).elim

/-- Lindelöf Σ-spaces with Lindelöf deleted square have countable
networks if they are Hausdorff. -/
theorem network_of_deleted_square [T2Space X] (h : LindelofSigma X)
    (hd : IsLindelof (diagonal X)ᶜ) : CountableNetwork X := by
  obtain ⟨S, hs, -, he⟩ := exists_separating_of_lindelof_deleted_square hd
  obtain ⟨N, hn, hN⟩ := h.exists_network he
  exact ⟨⟨_, (hn.prod (countable_ofPred_finite_subset hs)).image _, hN⟩⟩

/-- A Hausdorff Lindelöf Σ-space with Gδ diagonal has a countable network. -/
theorem network_of_diagonal [T2Space X] (h : LindelofSigma X)
    (hd : IsGδ (diagonal X)) : CountableNetwork X :=
  h.network_of_deleted_square (lindelof_deleted_square (h.prod h).lindelof hd)

end LindelofSigma

end TopologyByExample

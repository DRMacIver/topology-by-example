/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.ArtinianProductClosed

/-!
# Separating sets in the private extension

The trace on the base of a closed set is its projection. A closed discrete
set lies entirely in the base. These observations transfer pseudonormality
and collectionwise Hausdorffness in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

/-- Each point specializes to the base point in its fibre. -/
theorem specializes_base (p : PrivateExtension X) : p ⤳ base (proj p) := by
  cases p with
  | base x => exact specializes_refl _
  | leaf x i => exact specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.2 x hx i

/-- Pseudonormality is preserved and reflected. -/
theorem pseudonormal_iff : PseudonormalSpace (PrivateExtension X) ↔ PseudonormalSpace X := by
  refine ⟨fun _ ↦ PseudonormalSpace.of_isClosedEmbedding embedding, fun _ ↦ ⟨?_⟩⟩
  intro A B ha hA hB hd
  have h := PseudonormalSpace.out (ha.preimage embedding.injective)
    (hA.preimage embedding.continuous) (hB.preimage embedding.continuous) (hd.preimage base)
  exact (h.preimage continuous_proj).mono
    (fun x hx ↦ (specializes_base x).mem_closed hA hx)
    (fun x hx ↦ (specializes_base x).mem_closed hB hx)

/-- The closed discrete subsets have no leaves. -/
theorem base_proj_eq_of_closed_discrete {D : Set (PrivateExtension X)} (hc : IsClosed D)
    (hd : IsDiscrete D) (d : D) : base (proj d.val) = d.val := by
  have hm := (specializes_base d.val).mem_closed hc d.property
  obtain ⟨U, hU, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ hm
  have h : base (proj d.val) ∈ U := (show base (proj d.val) ∈ U ∩ D by rw [he]; rfl).1
  have hx : d.val ∈ U ∩ D := ⟨(specializes_base d.val).mem_open hU h, d.property⟩
  rw [he] at hx
  exact (mem_singleton_iff.mp hx).symm

/-- A disjoint expansion on the base pulls back to the private extension. -/
theorem collectionwiseHausdorff_iff :
    CollectionwiseHausdorffSpace (PrivateExtension X) ↔ CollectionwiseHausdorffSpace X := by
  refine ⟨fun _ ↦ CollectionwiseHausdorffSpace.of_closedEmbedding embedding, fun h ↦ ⟨?_⟩⟩
  intro D hc hd
  obtain ⟨U, ho, hm, hp⟩ := h.expand _ (hc.preimage embedding.continuous)
    (hd.preimage embedding.continuous.continuousOn embedding.injective)
  let j (d : D) : base ⁻¹' D := ⟨proj d.val, (specializes_base d.val).mem_closed hc d.property⟩
  have hj : Function.Injective j := by
    intro d e he
    apply Subtype.ext
    rw [← base_proj_eq_of_closed_discrete hc hd d, ← base_proj_eq_of_closed_discrete hc hd e]
    exact congrArg base (congrArg Subtype.val he)
  exact ⟨fun d ↦ expand (U (j d)), fun d ↦ open_expand (ho _),
    fun d ↦ hm (j d), fun _ _ hn ↦ (hp (hj.ne hn)).preimage proj⟩

end TopologyByExample.PrivateExtension

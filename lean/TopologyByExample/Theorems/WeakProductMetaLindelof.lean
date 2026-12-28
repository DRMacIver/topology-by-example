/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductCoverSummary
public import TopologyByExample.Theorems.ClosedRefinements

/-!
# Point-countable refinements from finite faces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Covers

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

/-- Point countability for an indexed family. -/
def pointCountable {Y : Type} : Condition Y := fun V ↦ ∀ x, {j | x ∈ V j}.Countable

theorem lift_meta (h : ∀ Q : Set I, Q.Finite → MetaLindelofSpace (Face X Q)) :
    Liftable b pointCountable := by
  intro F W ho hz
  obtain ⟨V, hv, hp⟩ := (h F F.finite_toSet).refineCover (range W) (forall_mem_range.mpr ho)
    (face_cover W hz)
  refine ⟨V 0, Subtype.val, fun v ↦ (hv 0).isOpen _ v.property, fun z ↦ ?_, fun v ↦ ?_,
    fun x ↦ ?_⟩
  · obtain ⟨v, hv', he⟩ := mem_sUnion.mp ((hv 0).cover.symm ▸ mem_univ z)
    exact ⟨⟨v, hv'⟩, he⟩
  · obtain ⟨_, ⟨z, rfl⟩, he⟩ := (hv 0).refines _ v.property
    exact ⟨z, he⟩
  have hq : {v ∈ V 0 | project F x ∈ v}.Countable := hp (project F x)
  apply (hq.preimage (f := (Subtype.val : V 0 → _)) Subtype.val_injective).mono
  intro j hj
  exact ⟨j.property, hj⟩

theorem metaLindelof_iff [∀ i, T1Space (X i)] :
    MetaLindelofSpace (Space b) ↔ ∀ Q : Set I, Q.Finite → MetaLindelofSpace (Face X Q) := by
  refine ⟨fun _ _ hq ↦ (closed_fill b hq).metaLindelofSpace, fun h ↦ ?_⟩
  constructor
  intro U ho hc
  choose s hs using lift_step (lift_meta (b := b) h) ho hc
  refine ⟨fun _ ↦ refinement s, fun _ ↦ ⟨refinement_open s ho, refinement_cover s,
    refinement_subset s⟩, fun x ↦ ?_⟩
  have ht (n : ℕ) := (level_point_countable s x (fun F ↦ hs F x) n ∅).image
    (level s n ∅).sets
  refine (countable_iUnion ht).mono ?_
  rintro v ⟨hv, hx⟩
  obtain ⟨n, i, rfl⟩ := mem_iUnion.mp hv
  exact mem_iUnion.mpr ⟨n, i, hx, rfl⟩

end Covers

end TopologyByExample.WeakProduct

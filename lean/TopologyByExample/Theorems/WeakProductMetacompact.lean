/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductCoverSummary
public import TopologyByExample.Theorems.Metacompactness

/-!
# Point-finite refinements from finite faces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Covers

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

/-- Point finiteness for an indexed family. -/
def pointFinite {Y : Type} : Condition Y := fun V ↦ ∀ x, {j | x ∈ V j}.Finite

theorem lift_metacompact (h : ∀ Q : Set I, Q.Finite → MetacompactSpace (Face X Q)) :
    Liftable b pointFinite := by
  intro F W ho hz
  have := h F F.finite_toSet
  obtain ⟨V, hv, hc, hp, hr⟩ := MetacompactSpace.pointFinite_refinement (range W)
    (forall_mem_range.mpr ho) (face_cover W hz)
  refine ⟨V, Subtype.val, fun v ↦ hv _ v.property, fun z ↦ ?_, fun v ↦ ?_,
    fun x ↦ hp (project F x)⟩
  · obtain ⟨v, hv', he⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ z)
    exact ⟨⟨v, hv'⟩, he⟩
  obtain ⟨_, ⟨z, rfl⟩, he⟩ := hr _ v.property
  exact ⟨z, he⟩

theorem metacompact_iff [∀ i, T1Space (X i)] :
    MetacompactSpace (Space b) ↔ ∀ Q : Set I, Q.Finite → MetacompactSpace (Face X Q) := by
  refine ⟨fun _ _ hq ↦ (closed_fill b hq).metacompactSpace, fun h ↦ ?_⟩
  constructor
  intro U ho hc
  choose s hs using lift_step (lift_metacompact (b := b) h) ho hc
  refine ⟨refinement s, refinement_open s ho, refinement_cover s, fun x ↦ ?_,
    refinement_subset s⟩
  have ht (n : ℕ) := (level_point_finite s x (fun F ↦ hs F x) n ∅).image
    (level s n ∅).sets
  have hf := ((finite_le_nat (remaining ∅ x)).biUnion fun n _ ↦ ht n).preimage
    (show Function.Injective (Subtype.val : refinement s → _) from Subtype.val_injective).injOn
  refine hf.subset ?_
  rintro ⟨v, hv⟩ hx
  obtain ⟨n, i, rfl⟩ := mem_iUnion.mp hv
  exact mem_iUnion₂.mpr ⟨n, level_bound s n ∅ x i hx, i, hx, rfl⟩

end Covers

end TopologyByExample.WeakProduct

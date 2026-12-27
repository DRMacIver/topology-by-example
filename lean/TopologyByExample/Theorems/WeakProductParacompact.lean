/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductCoverSummary
public import TopologyByExample.Theorems.BiconnectedBridgeParacompact

/-!
# Paracompactness from finite faces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Covers

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

theorem lift_paracompact (h : ∀ Q : Set I, Q.Finite → ParacompactSpace (Face X Q)) :
    Liftable b (fun V ↦ LocallyFinite V) := by
  intro F W ho hz
  have := h F F.finite_toSet
  obtain ⟨V, hv, hc, hp, hr⟩ := precise_refinement W ho (eq_univ_of_forall fun z ↦
    mem_iUnion.mpr ⟨z, hz z⟩)
  exact ⟨_, V, hv, fun z ↦ mem_iUnion.mp (hc.symm ▸ mem_univ z), fun v ↦ ⟨v, hr v⟩,
    hp.preimage_continuous (continuous_project (b := b) (F : Set I))⟩

theorem paracompact_iff [∀ i, T1Space (X i)] [∀ i, RegularSpace (X i)] :
    ParacompactSpace (Space b) ↔ ∀ Q : Set I, Q.Finite → ParacompactSpace (Face X Q) := by
  refine ⟨fun _ _ hq ↦ (closed_fill b hq).paracompactSpace, fun h ↦ ?_⟩
  apply paracompactSpace_of_sigma_locallyFinite
  intro U ho hc
  choose s hs using lift_step (lift_paracompact (b := b) h) ho hc
  refine ⟨fun n ↦ range (level s n ∅).sets,
    fun n ↦ forall_mem_range.mpr (level_open s ho n ∅), ?_,
    fun n ↦ (level_locally_finite s hs n ∅).on_range,
    fun n ↦ forall_mem_range.mpr (level_refines s n ∅)⟩
  exact eq_univ_of_forall fun x ↦ by
    obtain ⟨n, i, hx⟩ := level_covers s x ∅
    exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr ⟨_, mem_range_self i, hx⟩⟩

end Covers

end TopologyByExample.WeakProduct

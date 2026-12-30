/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.FeebleCompactness

/-!
# Closed sets in ccc nodec spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

variable {X : Type*} [TopologicalSpace X]

/-- Exhaust an open set up to a nowhere dense remainder by countably
many closures of pairwise disjoint open sets. -/
theorem dense_pieces (hq : QuasiRegularSpace X)
    (hcc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    {U : Set X} (ho : IsOpen U) :
    ∃ W : Set (Set X), W.Countable ∧ (∀ V ∈ W, closure V ⊆ U) ∧
      IsNowhereDense (U \ ⋃ V : W, closure V.val) := by
  let C := {V : Set X | IsOpen V ∧ V.Nonempty ∧ closure V ⊆ U}
  obtain ⟨W, ⟨hc, hd⟩, hm⟩ := zorn_subset
    {W : Set (Set X) | W ⊆ C ∧ W.PairwiseDisjoint id} fun T ht hch ↦ by
      exact ⟨⋃₀ T, ⟨sUnion_subset fun V hv ↦ (ht hv).1,
        (pairwise_sUnion hch.directedOn).mpr fun V hv ↦ (ht hv).2⟩,
        fun V hv ↦ subset_sUnion_of_mem hv⟩
  have hs : U ⊆ closure (⋃₀ W) := by
    intro x hx
    by_contra hn
    obtain ⟨V, hv, hne, hsub⟩ := hq _ (ho.sdiff isClosed_closure) ⟨x, hx, hn⟩
    have hmem : V ∈ W := by
      refine hm (show insert V W ⊆ C ∧ (insert V W).PairwiseDisjoint id from
        ⟨insert_subset ⟨hv, hne, hsub.trans sdiff_subset⟩ hc, ?_⟩)
        (subset_insert _ _) (mem_insert _ _)
      exact pairwiseDisjoint_insert.mpr ⟨hd, fun b hb _ ↦ disjoint_left.mpr fun _ h h' ↦
        (hsub (subset_closure h)).2 (subset_closure (mem_sUnion_of_mem h' hb))⟩
    obtain ⟨y, hy⟩ := hne
    exact (hsub (subset_closure hy)).2 (subset_closure (mem_sUnion_of_mem hy hmem))
  have hw := isOpen_sUnion fun _ he ↦ (hc he).1
  have hf : IsNowhereDense (frontier (⋃₀ W)) :=
    isClosed_frontier.isNowhereDense_iff.mpr (by
      rw [← frontier_compl]
      exact interior_frontier hw.isClosed_compl)
  refine ⟨W, hcc W (fun _ h ↦ ⟨(hc h).1, (hc h).2.1⟩) hd, fun _ h ↦ (hc h).2.2, hf.mono ?_⟩
  intro y hy
  refine ⟨hs hy.1, fun h ↦ ?_⟩
  obtain ⟨b, hb, hby⟩ := interior_subset h
  exact hy.2 (mem_iUnion.mpr ⟨⟨b, hb⟩, subset_closure hby⟩)

/-- Every open set is Fσ in a quasi-regular nodec space satisfying
the countable chain condition. -/
theorem gdelta (hn : NodecSpace X) (hq : QuasiRegularSpace X)
    (hcc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : GDeltaSpace X := by
  constructor
  intro F hf
  obtain ⟨W, hc, hs, hr⟩ := dense_pieces hq hcc hf.isOpen_compl
  have : Countable W := hc.to_subtype
  have he : F = (Fᶜ \ ⋃ V : W, closure V.val)ᶜ ∩ ⋂ V : W, (closure V.val)ᶜ := by
    ext x
    simp only [mem_inter_iff, mem_compl_iff, Set.mem_sdiff, mem_iUnion, mem_iInter]
    exact ⟨fun h ↦ ⟨fun hb ↦ hb.1 h, fun V hx ↦ hs _ V.property hx h⟩,
      fun h ↦ by_contra fun ht ↦ h.1 ⟨ht, fun ⟨V, hx⟩ ↦ h.2 V hx⟩⟩
  rw [he]
  exact ((hn _ hr).isOpen_compl.isGδ).inter
    (IsGδ.iInter_of_isOpen fun _ ↦ isClosed_closure.isOpen_compl)

end TopologyByExample.RigidTraces

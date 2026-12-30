/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCozero.Support

/-!
# Cozero complements by disjoint selection

Use a maximal disjoint family of small cozero sets. Under the
countable chain condition its union is again a cozero set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Functions

variable {X : Type*} [TopologicalSpace X]

/-- Every open set contains a cozero subset dense in that open set. -/
theorem dense_cozero (hl : Local X) (hq : QuasiRegularSpace X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (U : Set X) (ho : IsOpen U) :
    ∃ V, IsCozero V ∧ V ⊆ U ∧ U ⊆ closure V := by
  let B := {W : Set X | IsCozero W ∧ W.Nonempty ∧ W ⊆ U}
  let P := {S : Set (Set X) | S ⊆ B ∧ S.PairwiseDisjoint id}
  have hz (c : Set (Set (Set X))) (hs : c ⊆ P) (ht : IsChain (· ⊆ ·) c) :
      ∃ S ∈ P, ∀ T ∈ c, T ⊆ S := by
    refine ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hs h).1, ?_⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
    intro V hv W hw hn
    obtain ⟨A, ha, hv⟩ := mem_sUnion.mp hv
    obtain ⟨C, hd, hw⟩ := mem_sUnion.mp hw
    rcases ht.total ha hd with h | h
    · exact (hs hd).2 (h hv) hw hn
    exact (hs ha).2 hv (h hw) hn
  obtain ⟨S, ⟨hs, hd⟩, hm⟩ := zorn_subset P hz
  have hsc := hc S (fun _ h ↦ ⟨(hs h).1.isOpen, (hs h).2.1⟩) hd
  refine ⟨⋃₀ S, isCozero_sUnion hsc (fun _ h ↦ (hs h).1),
    sUnion_subset (fun _ h ↦ (hs h).2.2), ?_⟩
  intro x hx
  by_contra hn
  obtain ⟨f, ⟨z, hz⟩, hf⟩ := inside hl hq (ho.inter isClosed_closure.isOpen_compl) ⟨x, hx, hn⟩
  let V := {x | f x ≠ 0}
  have hv : V ⊆ U ∩ (closure (⋃₀ S))ᶜ := by
    intro y hy
    by_contra h
    exact hy (hf y h)
  have hv' : V ∈ B := by
    refine ⟨⟨f, f.continuous, ?_⟩, ⟨z, hz⟩, hv.trans inter_subset_left⟩
    ext y
    simp [V]
  have hin : insert V S ∈ P := by
    refine ⟨insert_subset hv' hs, pairwiseDisjoint_insert.mpr ⟨hd, ?_⟩⟩
    intro W hw _
    exact disjoint_left.mpr fun y hy hy' ↦ (hv hy).2
      (subset_closure (mem_sUnion.mpr ⟨W, hw, hy'⟩))
  have hVS := hm hin (subset_insert V S) (mem_insert V S)
  exact (hv hz).2 (subset_closure (mem_sUnion.mpr ⟨V, hVS, hz⟩))

theorem complemented (hl : Local X) (hq : QuasiRegularSpace X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CozeroComplementedSpace X := by
  constructor
  intro U _
  obtain ⟨V, hv, hs, hd⟩ := dense_cozero hl hq hc _ (isClosed_closure (s := U)).isOpen_compl
  refine ⟨V, hv, disjoint_left.mpr (fun _ hu hv ↦ hs hv (subset_closure hu)), ?_⟩
  intro x
  by_cases h : x ∈ closure U
  · exact closure_mono subset_union_left h
  exact closure_mono subset_union_right (hd h)

theorem indiscrete_metric [LocallyPseudoMetrizableSpace X] (hq : QuasiRegularSpace X)
    [StronglyConnectedSpace X] : IndiscreteTopology X := indiscrete local_metric hq

theorem indiscrete_compact [LocallyCompactSpace X] [LocallyHausdorffSpace X]
    (hq : QuasiRegularSpace X) [StronglyConnectedSpace X] : IndiscreteTopology X :=
  indiscrete local_compact hq

theorem complemented_metric [LocallyPseudoMetrizableSpace X] (hq : QuasiRegularSpace X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CozeroComplementedSpace X := complemented local_metric hq hc

theorem complemented_compact [LocallyCompactSpace X] [LocallyHausdorffSpace X]
    (hq : QuasiRegularSpace X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CozeroComplementedSpace X := complemented local_compact hq hc

end Functions

end TopologyByExample.HalfLineBridges

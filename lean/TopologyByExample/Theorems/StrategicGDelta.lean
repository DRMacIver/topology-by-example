/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.HausdorffKMenger.Histories
import all TopologyByExample.Theorems.HausdorffKMenger.Tests
import Mathlib.Topology.GDelta.Basic

/-!
# Single-selection games and countable subcovers by Gδ sets

Choose countably many possible responses after each history.
The retained histories give a countable subfamily still covering
every target, from single points to arbitrary compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CoverGames

open CountableHistories

variable {X : Type*} [TopologicalSpace X] {k : Kind}

private theorem initial_move {G : Set (Set X)} (ho : ∀ A ∈ G, IsGδ A)
    (hc : Covers k G) (hu : univ ∉ G) (he : ∃ K : Set X, k.target K) :
    Nonempty (Move k X) := by
  let U := {V : Set X | IsOpen V ∧ V ≠ univ}
  have hv : Covers k U := by
    intro K hk
    obtain ⟨A, ha, hs⟩ := hc K hk
    obtain ⟨D, hd, _, rfl⟩ := ho A ha
    obtain ⟨V, hV, hv⟩ : ∃ V ∈ D, V ≠ univ := by
      by_contra! hn
      have he : ⋂₀ D = univ := eq_univ_of_forall fun x ↦ mem_sInter.mpr fun V h ↦
        (hn V h).symm ▸ mem_univ x
      exact hu (he ▸ ha)
    exact ⟨V, ⟨hd V hV, hv⟩, hs.trans (sInter_subset_of_mem hV)⟩
  obtain ⟨K, hk⟩ := he
  obtain ⟨V, hm, _⟩ := hv K hk
  exact ⟨U, ⟨V, hm⟩, fun _ hv ↦ hv.1, fun _ hm ↦ hm.2 rfl, hv⟩

private theorem possible_target (u₀ : Move k X) (he : ∃ K : Set X, k.target K)
    {F : Move k X → Set (Set X)} (hf : ∀ u, F u ⊆ u.val ∧ Size.one.allows (F u)) :
    ∃ K : Set X, k.target K ∧ ∀ V, IsOpen V → K ⊆ V → ∃ u, ∀ A ∈ F u, A ⊆ V := by
  let B := {V : Set X | IsOpen V ∧ ¬ ∃ u, ∀ A ∈ F u, A ⊆ V}
  by_contra! hn
  have hb : Covers k B := by
    intro K hk
    obtain ⟨V, ho, hs, hn⟩ := hn K hk
    refine ⟨V, ⟨ho, ?_⟩, hs⟩
    rintro ⟨u, hu⟩
    obtain ⟨A, hm, ha⟩ := hn u
    exact ha (hu A hm)
  obtain ⟨K, hk⟩ := he
  obtain ⟨V, hv, -⟩ := hb K hk
  let u : Move k X := ⟨B, ⟨V, hv⟩, fun _ h ↦ h.1,
    fun _ h ↦ h.2 ⟨u₀, fun _ _ ↦ subset_univ _⟩, hb⟩
  obtain ⟨hs, A, ha⟩ := hf u
  have hm : A ∈ B := hs (ha.symm ▸ mem_singleton _)
  refine hm.2 ⟨u, ?_⟩
  rw [ha]
  exact forall_mem_singleton.mpr Subset.rfl

/-- The single-choice game thins covers by Gδ sets to countable covers,
for singletons, finite sets, or compact sets as the targets. -/
theorem Wins.gdelta_subcover (h : Wins k .one .history X) {G : Set (Set X)}
    (ho : ∀ A ∈ G, IsGδ A) (hc : Covers k G) :
    ∃ D ⊆ G, D.Countable ∧ Covers k D := by
  by_cases hu : univ ∈ G
  · exact ⟨{univ}, singleton_subset_iff.mpr hu, countable_singleton _,
      fun K _ ↦ ⟨univ, rfl, subset_univ K⟩⟩
  by_cases ht : ∃ K : Set X, k.target K
  · obtain ⟨u₀⟩ := initial_move ho hc hu ht
    obtain ⟨a, F, hf, hw⟩ := barrier h u₀
    choose K hk hm using fun p ↦ possible_target u₀ ht (hf p)
    choose A ha hs using fun p ↦ hc _ (hk p)
    choose V hv he using fun p ↦ (ho _ (ha p)).eq_iInter_nat
    choose U hu using fun p n ↦ hm p _ (hv p n) ((hs p).trans
      ((he p).symm ▸ iInter_subset (V p) n))
    let next (s : State k X) := range fun n ↦ step s (U s n)
    obtain ⟨e, he', hn⟩ := Hausdorff.countable_tree a next fun _ ↦ countable_range _
    refine ⟨A '' range e, image_subset_iff.mpr fun p _ ↦ ha p,
      (countable_range _).image _, ?_⟩
    intro T hT
    obtain ⟨p, hp, hm⟩ := hw _ he' T hT
    refine ⟨A p, mem_image_of_mem A hp, ?_⟩
    rw [he]
    refine subset_iInter fun n ↦ ?_
    obtain ⟨B, hb, htb⟩ := hm (U p n) (hn p hp (mem_range_self n))
    exact htb.trans (hu p n B hb)
  exact ⟨∅, empty_subset _, countable_empty, fun K hk ↦ False.elim (ht ⟨K, hk⟩)⟩

end TopologyByExample.CoverGames

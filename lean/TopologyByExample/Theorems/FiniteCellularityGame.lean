/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularOpenFiniteness
public import TopologyByExample.Theorems.PointGames
public import Mathlib.Topology.Baire.Lemmas

/-!
# The strong Choquet game on Baire spaces of finite cellularity

Any decreasing sequence of nonempty open sets has a common point.
Take a recurring regularization and avoid the frontiers inside it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CountablyManyRegularOpenSets

variable {X : Type*} [TopologicalSpace X] [CountablyManyRegularOpenSets X] [BaireSpace X]

/-- Each descending sequence of nonempty opens has nonempty intersection. -/
theorem open_intersection {U : ℕ → Set X} (ho : ∀ n, IsOpen (U n))
    (hn : ∀ n, (U n).Nonempty) (hm : Antitone U) :
    (⋂ n, U n).Nonempty := by
  have hh : ∃ᶠ n in atTop, ∃ V : Set X, IsRegularOpen V ∧ V = interior (closure (U n)) :=
    (Eventually.of_forall fun n ↦ ⟨_, isRegularOpen_interior_closure _, rfl⟩).frequently
  obtain ⟨V, hv, he⟩ := CountablyManyRegularOpenSets.finite.frequently_exists.mp hh
  have hs (n) : V ⊆ closure (U n) := by
    obtain ⟨k, hk, rfl⟩ := frequently_atTop.mp he n
    exact interior_subset.trans (closure_mono (hm hk))
  have hne : V.Nonempty := by
    obtain ⟨n, rfl⟩ := he.exists
    exact (hn n).mono (interior_maximal subset_closure (ho n))
  have hd : Dense (⋂ n, (frontier (U n))ᶜ) := by
    refine dense_iInter_of_isOpen (fun n ↦ isClosed_frontier.isOpen_compl) fun n ↦ ?_
    rw [← interior_eq_empty_iff_dense_compl, ← frontier_compl]
    exact interior_frontier (ho n).isClosed_compl
  obtain ⟨x, hx', hx⟩ := hd.exists_mem_open hv.isOpen hne
  refine ⟨x, mem_iInter.mpr fun n ↦ by_contra fun h ↦ ?_⟩
  exact mem_iInter.mp hx' n ⟨hs n hx, fun hi ↦ h (interior_subset hi)⟩

/-- Repeating every marked neighbourhood wins the strong Choquet game. -/
theorem stronglyChoquet_of_baire : StronglyChoquetSpace X := by
  refine ⟨fun _ _ p ↦ p.2, fun _ _ _ h ↦ ⟨h, Subset.rfl⟩, fun p hp hn ↦ ?_⟩
  have hm : Antitone fun n ↦ (p n).2 := antitone_nat_of_succ_le hn
  obtain ⟨x, hx⟩ := open_intersection (U := fun n ↦ interior (p n).2)
    (fun n ↦ isOpen_interior)
    (fun n ↦ ⟨_, mem_interior_iff_mem_nhds.mpr (hp n)⟩)
    (fun _ _ h ↦ interior_mono (hm h))
  exact ⟨x, fun n ↦ interior_subset (mem_iInter.mp hx n)⟩

end TopologyByExample.CountablyManyRegularOpenSets

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IdealRefinement
public import TopologyByExample.Theorems.PointGames

/-!
# Closed envelopes for the strong Choquet game

Ordinary neighbourhoods control where a limit can be. A countable
list of closed exceptions records how such a point could still miss
a refined neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.DeletionChoquet

open Set Filter Topology TopologicalSpace IdealRefinement


variable {X : Type*} [TopologicalSpace X] {J : Order.Ideal (Set X)}

/-- Each allowed deletion can be covered by countably many closed
allowed deletions. The closed sets may be larger than the deletion. -/
def Covered (J : Order.Ideal (Set X)) : Prop :=
  ∀ E ∈ J, ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ F n ∈ J) ∧ E ⊆ ⋃ n, F n

/-- A move made by the player marking the points. -/
abbrev Move (J : Order.Ideal (Set X)) := IdealRefinement J × Set (IdealRefinement J)

/-- Assign an ordinary neighbourhood and closed envelopes to each marked move. -/
structure Plan (J : Order.Ideal (Set X)) where
  /-- Ordinary neighbourhood. -/
  region : Move J → Set X
  /-- Closed envelopes. -/
  part : Move J → ℕ → Set X
  near : ∀ p, region p ∈ 𝓝 (toBase p.1)
  closed : ∀ p m, IsClosed (part p m)
  allowed : ∀ p m, part p m ∈ J
  cover : ∀ p, p.2 ∈ 𝓝 p.1 → ∀ z, toBase z ∈ region p → z ∉ p.2 → ∃ m, toBase z ∈ part p m

theorem plan_exists (h : Covered J) : Nonempty (Plan J) := by
  classical
  have hs (p : Move J) : ∃ U ∈ 𝓝 (toBase p.1), ∃ F : ℕ → Set X,
      (∀ m, IsClosed (F m) ∧ F m ∈ J) ∧
      (p.2 ∈ 𝓝 p.1 → ∀ z, toBase z ∈ U → z ∉ p.2 → ∃ m, toBase z ∈ F m) := by
    by_cases hp : p.2 ∈ 𝓝 p.1
    · obtain ⟨U, hu, hx, E, he, -, ht⟩ := IdealRefinement.mem_nhds_iff.mp hp
      obtain ⟨F, hf, hs⟩ := h E he
      refine ⟨U, hu.mem_nhds hx, F, hf, fun _ z hz hn ↦ mem_iUnion.mp (hs ?_)⟩
      exact of_not_not fun hm ↦ hn (ht ⟨hz, hm⟩)
    exact ⟨univ, univ_mem, fun _ ↦ ∅, fun _ ↦ ⟨isClosed_empty, IdealRefinement.empty_mem⟩,
      fun he ↦ (hp he).elim⟩
  choose U hu F hf hm using hs
  exact ⟨⟨U, F, hu, fun p m ↦ (hf p m).1, fun p m ↦ (hf p m).2, hm⟩⟩

/-- An ordinary limit in a closed envelope forces the mark to be in
it. Every point retained in that envelope must be the mark itself. -/
theorem guard_exists [RegularSpace X] (x : IdealRefinement J)
    {F : Set X} (hf : IsClosed F) (ha : F ∈ J) :
    ∃ U ∈ 𝓝 x, (∀ y ∈ closure (toBase '' U), y ∈ F → toBase x ∈ F) ∧
      ∀ z ∈ U, toBase z ∈ F → z = x := by
  by_cases hx : toBase x ∈ F
  · have hc := isClosed_of_mem (IdealRefinement.mem_mono ha
      (show F \ {toBase x} ⊆ F from sdiff_subset))
    refine ⟨_, hc.isOpen_compl.mem_nhds (x := x) (fun h ↦ h.2 rfl), fun _ _ _ ↦ hx, ?_⟩
    exact fun z hz hm ↦ toBase.injective (of_not_not fun he ↦ hz ⟨hm, he⟩)
  obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hf.isOpen_compl.mem_nhds hx)
  have hsub : toBase '' ((toBase (J := J)) ⁻¹' K) ⊆ K := image_preimage_subset _ _
  refine ⟨_, continuous_toBase.continuousAt.preimage_mem_nhds hk, ?_, ?_⟩
  · exact fun _ hy he ↦ (hs (closure_minimal hsub hc hy) he).elim
  · exact fun _ hz he ↦ (hs hz he).elim

end TopologyByExample.DeletionChoquet

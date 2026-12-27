/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanCutoffs

/-!
# Open covers from cutoffs

A tip has order one in every such cover. The order of a node
is bounded by one plus the number of its retained incidences.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set TopologicalSpace Space

variable {K : Type} (M : Data K) (f : (ℕ → K) → ℕ)

/-- Keep one basic neighbourhood at each tip, with all the node singletons. -/
def trim : M.Space → Set M.Space
  | tip x => M.basic x (f x)
  | node u => {node u}

theorem trim_open (p : M.Space) : IsOpen (M.trim f p) ∧ p ∈ M.trim f p := by
  cases p with
  | tip x => exact ⟨M.isOpen_basic x _, rfl⟩
  | node u => exact ⟨M.isOpen_node _, rfl⟩

theorem trim_cover : ⋃₀ range (M.trim f) = univ :=
  eq_univ_of_forall fun p ↦ ⟨_, mem_range_self p, (M.trim_open f p).2⟩

theorem trim_tip (x : ℕ → K) :
    {v ∈ range (M.trim f) | tip x ∈ v} ⊆ {M.trim f (tip x)} := by
  rintro _ ⟨⟨(y | u), rfl⟩, h⟩
  · rw [tip_mem_basic.mp h]
    exact rfl
  cases mem_singleton_iff.mp h

theorem trim_node (u : M.Node) :
    {v ∈ range (M.trim f) | node u ∈ v} ⊆
      insert {node u} ((M.trim f ∘ tip) '' M.retained f u) := by
  rintro _ ⟨⟨(x | v), rfl⟩, h⟩
  · exact Or.inr ⟨x, node_mem_basic.mp h, rfl⟩
  exact Or.inl (congrArg singleton (mem_singleton_iff.mp h).symm)

theorem trim_countable (h : ∀ u, (M.retained f u).Countable) (p : M.Space) :
    {v ∈ range (M.trim f) | p ∈ v}.Countable := by
  cases p with
  | tip x => exact (countable_singleton _).mono (M.trim_tip f x)
  | node u => exact (((h u).image _).insert _).mono (M.trim_node f u)

theorem trim_finite (h : ∀ u, (M.retained f u).Finite) (p : M.Space) :
    {v ∈ range (M.trim f) | p ∈ v}.Finite := by
  cases p with
  | tip x => exact (finite_singleton _).subset (M.trim_tip f x)
  | node u => exact (((h u).image _).insert _).subset (M.trim_node f u)

theorem trim_refinement {U : Set (Set M.Space)} (ho : ∀ v ∈ U, IsOpen v)
    (hc : ⋃₀ U = univ) : ∃ g, OpenRefinement U (range (M.trim g)) ∧
      ∀ u, M.retained g u ⊆ M.retained f u := by
  choose V hv hp using Refinements.member hc
  choose k hk using fun x : ℕ → K ↦ basic_of_open (ho _ (hv (tip x))) (hp (tip x))
  let g (x : ℕ → K) := max (f x) (k x)
  refine ⟨g, ⟨?_, M.trim_cover g, ?_⟩, fun _ _ h ↦
    ⟨(le_max_left _ _).trans h.1, h.2⟩⟩
  · rintro _ ⟨p, rfl⟩
    exact (M.trim_open g p).1
  rintro _ ⟨(x | u), rfl⟩
  · exact ⟨_, hv (tip x), (basic_mono (le_max_right _ _)).trans (hk x)⟩
  exact ⟨_, hv (node u), singleton_subset_iff.mpr (hp (node u))⟩

end TopologyByExample.TransversalFans.Data

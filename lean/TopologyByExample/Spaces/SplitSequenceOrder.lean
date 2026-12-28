/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceDevelopment
public import TopologyByExample.Theorems.Refinements

/-!
# Two families of pairwise disjoint open sets

For discrete fibres with disjoint patches on common cells, all
chosen rows are mutually disjoint and all chosen rays are mutually
disjoint. Complete this cover by the remaining singletons.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

/-- Patches of distinct directions do not overlap in common cells. -/
def SeparatePatches : Prop :=
  ∀ d e : Direction X, d ≠ e → ∀ u ∈ d.cells ∩ e.cells,
    Disjoint (M.patch d u.2) (M.patch e u.2)

/-- The row neighbourhoods at the given cutoffs. -/
def rows (f : X → ℕ) := range fun x ↦ M.row x (f x)

/-- The ray neighbourhoods at the given cutoffs. -/
def rays (g : Direction X → ℕ) := range fun d ↦ M.ray d (g d)

/-- Complete the two families with singletons outside their union. -/
def complete (f : X → ℕ) (g : Direction X → ℕ) :=
  (M.rows f ∪ M.rays g) ∪ singleton '' (⋃₀ (M.rows f ∪ M.rays g))ᶜ

variable (f : X → ℕ) (g : Direction X → ℕ)

theorem row_subsingleton (p : M.Space) : {V ∈ M.rows f | p ∈ V}.Subsingleton := by
  rintro _ ⟨⟨x, rfl⟩, hx⟩ _ ⟨⟨y, rfl⟩, hy⟩
  have h : x = y := Classical.byContradiction fun hne ↦
    disjoint_left.mp (row_apart hne) hx hy
  rw [h]

theorem ray_subsingleton (h : M.SeparatePatches) (p : M.Space) :
    {V ∈ M.rays g | p ∈ V}.Subsingleton := by
  rintro _ ⟨⟨d, rfl⟩, hd⟩ _ ⟨⟨e, rfl⟩, he⟩
  have hde : d = e := by
    cases p with
    | tip x => exact (tip_ray hd).elim
    | limit a => exact (limit_ray.mp hd).symm.trans (limit_ray.mp he)
    | site u a =>
      exact Classical.byContradiction fun hne ↦
        disjoint_left.mp (h d e hne u ⟨hd.1, he.1⟩) hd.2.2 he.2.2
  rw [hde]

private theorem one {A : Set (Set M.Space)} (h : A.Subsingleton) :
    ∃ V, A ⊆ {V} := by
  rcases h.eq_empty_or_singleton with rfl | ⟨V, rfl⟩
  · exact ⟨∅, empty_subset _⟩
  exact ⟨V, Subset.rfl⟩

theorem order_two (h : M.SeparatePatches) (p : M.Space) :
    ∃ U V : Set M.Space, {W ∈ M.complete f g | p ∈ W} ⊆ {U, V} := by
  by_cases hp : p ∈ ⋃₀ (M.rows f ∪ M.rays g)
  · obtain ⟨U, hu⟩ := M.one (M.row_subsingleton f p)
    obtain ⟨V, hv⟩ := M.one (M.ray_subsingleton g h p)
    refine ⟨U, V, ?_⟩
    rintro _ ⟨(hw | hw) | ⟨q, hq, rfl⟩, hx⟩
    · exact Or.inl (hu ⟨hw, hx⟩)
    · exact Or.inr (hv ⟨hw, hx⟩)
    exact (hq (mem_singleton_iff.mp hx ▸ hp)).elim
  refine ⟨{p}, ∅, ?_⟩
  rintro _ ⟨hw | ⟨q, hq, rfl⟩, hx⟩
  · exact (hp ⟨_, hw, hx⟩).elim
  exact Or.inl (congrArg singleton (mem_singleton_iff.mp hx).symm)

end TopologyByExample.SplitSequences.Data

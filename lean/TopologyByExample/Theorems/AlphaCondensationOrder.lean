/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetCharacterization
public import TopologyByExample.Theorems.DiscreteCovers

/-!
# Open covers ordered by the ranks of their centres

When each nonempty closed subspace has a nonempty relatively open
σ-discrete piece, assign each point to a first open set containing it.
The points assigned to any one open set form a σ-discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScatteredBy

variable {X : Type*} [TopologicalSpace X]

/-- The points assigned to each centre lie in countably many discrete
sets. Two points in each other's assigned open sets have the same centre. -/
theorem discrete_assignment (h : ScatteredBy (fun K : Set X ↦ SigmaDiscreteSpace K)) :
    ∃ (V : X → Set X) (a : X → X) (D : X → ℕ → Set X),
      (∀ x, IsOpen (V x)) ∧ (∀ x, x ∈ V (a x)) ∧
      (∀ x y, x ∈ V (a y) → y ∈ V (a x) → a x = a y) ∧
      (∀ i m, IsDiscrete (D i m)) ∧ ∀ x, ∃ m, x ∈ D (a x) m := by
  classical
  obtain ⟨r, hr⟩ := scatteredBy_iff_rank.mp h
  choose W hw K hk hK using hr
  choose V hV ho hv using fun x ↦ mem_nhds_iff.mp (hw x)
  have first (x : X) : ∃ i, x ∈ V i ∧ ∀ j, x ∈ V j →
      r i ≤ r j ∧ (r j = r i → ¬ WellOrderingRel j i) := by
    obtain ⟨_, ⟨i, hi, rfl⟩, hmin⟩ := Ordinal.lt_wf.has_min (r '' {i | x ∈ V i})
      ⟨r x, mem_image_of_mem _ (hv x)⟩
    obtain ⟨k, ⟨hx, he⟩, hh⟩ := (WellOrderingRel.isWellOrder (α := X)).wf.has_min
      {j | x ∈ V j ∧ r j = r i} ⟨i, hi, rfl⟩
    exact ⟨k, hx, fun j hj ↦ ⟨he.trans_le (le_of_not_gt (hmin _ (mem_image_of_mem _ hj))),
      fun he' ↦ hh j ⟨hj, he'.trans he⟩⟩⟩
  choose a ha hfirst using first
  choose L hl hd using fun i ↦ (hk i).out
  let D (i : X) (m : ℕ) := Subtype.val '' L i m
  refine ⟨V, a, D, ho, ha, ?_, fun i m ↦ (hd i m).image IsInducing.subtypeVal, ?_⟩
  · intro x y hx hy
    have h₁ := hfirst x _ hx
    have h₂ := hfirst y _ hy
    have he := le_antisymm h₁.1 h₂.1
    rcases trichotomous_of WellOrderingRel (a x) (a y) with h | h | h
    · exact (h₂.2 he h).elim
    · exact h
    exact (h₁.2 he.symm h).elim
  intro x
  have hx := hK (a x) x (hV _ (ha x)) (hfirst x x (hv x)).1
  let y : K (a x) := ⟨x, hx⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp ((hl (a x)).symm ▸ mem_univ y : y ∈ ⋃ m, L (a x) m)
  exact ⟨m, y, hm, rfl⟩

end TopologyByExample.ScatteredBy

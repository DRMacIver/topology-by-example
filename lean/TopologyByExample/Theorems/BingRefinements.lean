/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Theorems.Refinements
import Mathlib.Tactic.TypeStar

/-!
# Subparacompactness of Bing's Example H

For each closed discrete set in a countable cover we refine an arbitrary open
cover to make its order one at every point of that set. The distinguished
points of Example H and its bounded height levels supply such a cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem isolate_layer {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D)
    (x : X) : ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ ∀ y ∈ D, y ∈ W → y = x := by
  by_cases hx : x ∈ D
  · obtain ⟨W, hw, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
    refine ⟨W, hw, (show x ∈ W ∩ D from he.symm ▸ mem_singleton x).1, ?_⟩
    intro y hy hyw
    exact mem_singleton_iff.mp (he ▸ (show y ∈ W ∩ D from ⟨hyw, hy⟩))
  · exact ⟨Dᶜ, hc.isOpen_compl, hx, fun _ hy hy' ↦ (hy' hy).elim⟩

/-- A countable cover by closed discrete subsets gives subparacompactness. -/
theorem subparacompact_of_closed_discrete_cover (D : ℕ → Set X)
    (hc : ∀ n, IsClosed (D n)) (hd : ∀ n, IsDiscrete (D n)) (hu : ⋃ n, D n = univ) :
    SubparacompactSpace X := by
  constructor
  intro U ho hU
  choose A hA ha using Refinements.member hU
  choose W hw hx he using fun n ↦ isolate_layer (hc n) (hd n)
  let V (n : ℕ) (x : X) := A x ∩ W n x
  refine ⟨fun n ↦ range (V n), fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (ho _ (hA x)).inter (hw n x)
  · exact eq_univ_of_forall fun x ↦
      mem_sUnion.mpr ⟨_, mem_range_self x, ha x, hx n x⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨_, hA x, inter_subset_left⟩
  · intro y
    obtain ⟨n, hy⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ y : y ∈ ⋃ n, D n)
    refine ⟨n, ?_⟩
    rintro _ ⟨⟨x, rfl⟩, h⟩ _ ⟨⟨z, rfl⟩, h'⟩
    exact congrArg (V n) ((he n x y hy h.2).symm.trans (he n z y hy h'.2))

namespace BingExampleH

/-- The distinguished points and the bounded height levels give refinements
of order one at each point in some stage. -/
theorem subparacompact : SubparacompactSpace Space :=
  subparacompact_of_closed_discrete_cover closedLayer isClosed_closedLayer
    isDiscrete_closedLayer iUnion_closedLayer

/-- In particular Bing's Example H is submetacompact. -/
theorem submetacompact : SubmetacompactSpace Space :=
  submeta_of_subpara (h := subparacompact)

end BingExampleH

end TopologyByExample

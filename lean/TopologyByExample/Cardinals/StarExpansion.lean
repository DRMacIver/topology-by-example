/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StarDegrees
public import TopologyByExample.Cardinals.CoverReduction
import Mathlib.Tactic.TypeStar

/-!
# A lower bound for weak extent from a family of open sets

A closed set of marked points with a point-countable expansion
by open sets meeting no other marks has cardinal at most the
weak extent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace
open TopologyByExample.StarCover

namespace TopologyByExample.Cardinals

universe u

/-- The cardinality of a closed set with an expansion of multiplicity
at most the weak extent is at most the weak extent. -/
theorem mk_le_weakExtent_of_markers {X I : Type u} [TopologicalSpace X]
    (p : I → X) (hc : IsClosed (range p)) (U : I → Set X) (ho : ∀ i, IsOpen (U i))
    (h : ∀ i j, p i ∈ U j ↔ i = j)
    (hn : ∀ x : X, #{i | x ∈ U i} ≤ weakExtent X) :
    #I ≤ weakExtent X := by
  let V := insert (range p)ᶜ (range U)
  have hV : ∀ v ∈ V, IsOpen v := by
    rintro v (rfl | ⟨i, rfl⟩)
    · exact hc.isOpen_compl
    · exact ho i
  have hu : ⋃₀ V = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range p
    · obtain ⟨i, rfl⟩ := hx
      exact mem_sUnion.mpr ⟨_, mem_insert_of_mem _ (mem_range_self i), (h i i).mpr rfl⟩
    exact mem_sUnion.mpr ⟨_, mem_insert _ _, hx⟩
  obtain ⟨A, hm, he⟩ := (weakExtent_le_iff (aleph0_le_weakExtent X)).mp le_rfl V hV hu
  have hall : ⋃ x : A, {i | x.val ∈ U i} = (univ : Set I) := by
    refine eq_univ_of_forall fun i ↦ ?_
    obtain ⟨v, hv, hi, x, hx, hx'⟩ :=
      mem_star.mp (show p i ∈ star A V by rw [he]; trivial)
    rcases hv with rfl | ⟨j, rfl⟩
    · exact (hi (mem_range_self _)).elim
    have hh := (h i j).mp hi
    subst j
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, hx'⟩
  exact (mk_univ.symm.trans (congrArg (fun s : Set I ↦ #s) hall.symm)).le.trans
    (mk_iUnion_le_of_bounds (aleph0_le_weakExtent X) hm (fun x ↦ hn x.val))

end TopologyByExample.Cardinals

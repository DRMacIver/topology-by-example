/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularDiagonal
import Mathlib.Tactic.TypeStar

/-!
# Sequences of neighbourhoods defining regular Gδ sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- List the neighbourhoods in a regular Gδ presentation, adjoining
the whole space if necessary. -/
theorem IsRegularGDelta.sequence {S : Set X} (h : IsRegularGDelta S) :
    ∃ W : ℕ → Set X, (∀ n, IsOpen (W n) ∧ S ⊆ W n) ∧ (⋂ n, closure (W n)) = S := by
  obtain ⟨U, hc, ho, he⟩ := h
  obtain ⟨W, hw⟩ := (hc.insert univ).exists_eq_range (insert_nonempty _ _)
  have hh (n) : IsOpen (W n) ∧ S ⊆ W n := by
    have hn : W n ∈ insert univ U := hw.symm ▸ mem_range_self n
    rcases hn with hn | hn
    · rw [hn]
      exact ⟨isOpen_univ, subset_univ _⟩
    exact ho _ hn
  refine ⟨W, hh, Subset.antisymm (fun x hx ↦ he.subset ?_)
    (subset_iInter fun n ↦ (hh n).2.trans subset_closure)⟩
  apply mem_iInter₂.mpr
  intro V hv
  obtain ⟨n, rfl⟩ := show V ∈ range W from hw ▸ mem_insert_of_mem _ hv
  exact mem_iInter.mp hx n

/-- Take finite initial intersections of the isolating open neighbourhoods. -/
theorem CountableClosedPseudocharacter.exists_antitone
    (h : CountableClosedPseudocharacter X) (x : X) :
    ∃ U : ℕ → Set X, Antitone U ∧ (∀ n, IsOpen (U n) ∧ x ∈ U n) ∧
      (⋂ n, closure (U n)) = {x} := by
  obtain ⟨V, hV, he⟩ := (h x).sequence
  let U (n : ℕ) := ⋂ i ≤ n, V i
  have hU (n : ℕ) : x ∈ U n := mem_iInter₂.mpr fun i _ ↦ (hV i).2 rfl
  refine ⟨U, fun _ _ h ↦ biInter_mono (Iic_subset_Iic.mpr h) fun _ _ ↦ Subset.rfl,
    fun n ↦ ⟨(finite_le_nat n).isOpen_biInter (fun i _ ↦ (hV i).1), hU n⟩,
    Subset.antisymm (Subset.trans ?_ he.subset)
      (singleton_subset_iff.mpr (mem_iInter.mpr fun n ↦ subset_closure (hU n)))⟩
  exact subset_iInter fun i ↦ (iInter_subset _ i).trans
    (closure_mono (fun _ hh ↦ mem_iInter₂.mp hh i le_rfl))

end TopologyByExample

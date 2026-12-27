/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinFibres

/-!
# Dense transversals

Choose a representative from each basic open set, avoiding all earlier first coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

variable {Z : Type} [TopologicalSpace Z] [SecondCountableTopology Z] [Nonempty Z]

theorem transversal (f : Z → ℂ)
    (h : ∀ U : Set Z, IsOpen U → U.Nonempty → ∀ A : Set ℂ, A.Countable → ∃ z ∈ U, f z ∉ A) :
    ∃ E : Set Z, E.Countable ∧ Dense E ∧ InjOn f E := by
  obtain ⟨z⟩ := ‹Nonempty Z›
  have hc := isBasis_countableBasis Z
  have hb : (countableBasis Z).Nonempty := by
    obtain ⟨B, hB, _, _⟩ := hc.exists_subset_of_mem_open (mem_univ z) isOpen_univ
    exact ⟨B, hB⟩
  obtain ⟨B, he⟩ := (countable_countableBasis Z).exists_eq_range hb
  have hm (i : ℕ) : B i ∈ countableBasis Z := he.symm ▸ mem_range_self _
  have hn (i : ℕ) : (B i).Nonempty :=
    ne_empty_iff_nonempty.mp fun hu ↦ empty_notMem_countableBasis Z (hu ▸ hm i)
  choose step hs using fun i (u : ∀ j, j < i → Z) ↦ h _ (hc.isOpen (hm i)) (hn i)
    (range fun j : Fin i ↦ f (u j.val j.isLt)) (Set.countable_range _)
  let w := wellFounded_lt.fix (C := fun _ : ℕ ↦ Z) step
  have hw (i) : w i ∈ B i ∧ ∀ j < i, f (w j) ≠ f (w i) := by
    have heq : w i = step i (fun j _ ↦ w j) :=
      WellFounded.fix_eq wellFounded_lt (C := fun _ : ℕ ↦ Z) step i
    rw [heq]
    exact ⟨(hs i (fun j _ ↦ w j)).1, fun j hj he' ↦
      (hs i (fun j _ ↦ w j)).2 ⟨⟨j, hj⟩, he'⟩⟩
  refine ⟨range w, Set.countable_range _, dense_iff_inter_open.mpr ?_, ?_⟩
  · rintro U hu ⟨x, hx⟩
    obtain ⟨C, hc', _, hh⟩ := hc.exists_subset_of_mem_open hx hu
    obtain ⟨i, rfl⟩ := (show C ∈ range B from he ▸ hc')
    exact ⟨w i, hh (hw i).1, mem_range_self _⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    rcases lt_trichotomy i j with hi | rfl | hi
    · exact ((hw j).2 _ hi hij).elim
    · rfl
    · exact ((hw i).2 _ hi hij.symm).elim

end TopologyByExample.VerticalBernstein

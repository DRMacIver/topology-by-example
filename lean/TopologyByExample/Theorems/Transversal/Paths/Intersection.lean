/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Fibres
public import TopologyByExample.Theorems.Transversal.Grid.Models
import TopologyByExample.Theorems.Transversal.Coordinates
import all TopologyByExample.Theorems.Transversal.Grid.Tests
import all TopologyByExample.Theorems.Transversal.Paths.Basic

/-!
# The intersection of the two convergence conditions

The same obstruction will occur in a binary product and in one
of the countable powers. The grid need only carry the two tests
jointly at the proposed limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Paths

open CardinalCharacteristics

variable {f : BoundingIndex → ℕ → ℕ}
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {x : X} {y : Y} {p : D → X} {q : D → Y}

/-- On any copy of the grid with the intersection test, the fibre rows
contradict the partial dichotomy. -/
theorem obstruction (hf : Scale f) (hp : Injective p)
    (hc : ∀ A, Converges x (p '' A) ↔ Confined A ∧ Bounded f A) : ¬PartialAt x := by
  have : Infinite Word := Infinite.of_injective (word (fun _ ↦ false))
    (fun _ _ h ↦ congrArg Sigma.fst h)
  obtain ⟨r⟩ : Nonempty (ℕ ≃ Word) := nonempty_equiv_of_countable
  apply Grid.Models.not_partial_of_test (P := fun A ↦ Confined A ∧ Bounded f A) r hp hc
  · intro w
    have he : range (Prod.mk w : ℕ → D) = fibre w := by
      ext d
      exact ⟨by rintro ⟨m, rfl⟩; exact rfl, fun h ↦ ⟨d.2, Prod.ext (Eq.symm h) rfl⟩⟩
    rw [he]
    exact ⟨confined_fibre w, bounded_fibre w⟩
  · intro g
    obtain ⟨A, ha, hb, he⟩ := select_fibres hf g
    exact ⟨A, ⟨ha, hb⟩, he⟩
  rintro A ⟨ha, hb⟩
  refine (finite_fibres ha hb).subset fun w hw ↦ ?_
  have hi : (Grid.sectionAt A w).Infinite := hw
  refine (hi.image (show Injective (Prod.mk w : ℕ → D) from
    fun _ _ h ↦ congrArg Prod.snd h).injOn).mono ?_
  rintro _ ⟨m, hm, rfl⟩
  exact ⟨rfl, hm⟩

/-- Combining the two tests on a diagonal defeats the partial dichotomy. -/
theorem failure (hf : Scale f) (hp : Injective p) (hq : Injective q)
    (ha : ∀ A, Converges x (p '' A) ↔ Confined A)
    (hb : ∀ A, Converges y (q '' A) ↔ Bounded f A) :
    ¬PartialAt (x, y) := by
  apply obstruction hf (p := fun d ↦ (p d, q d)) (fun _ _ h ↦ hp (congrArg Prod.fst h))
  intro A
  rw [converges_paired hp hq, ha, hb]

end TopologyByExample.Alpha.Transversal.Paths

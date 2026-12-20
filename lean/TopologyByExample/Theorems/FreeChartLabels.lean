/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.Data.Set.Card
import Mathlib.Tactic.TypeStar

/-!
# Lifting chart values on double overlaps

Order at most two determines a common reference chart on each overlap of distinct
charts. Lift the reference value and the ratio to it separately. The latter then
cancels in any increment shared by the two charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.FreeCharts

variable {X G : Type*} [Group G] {m : ℕ}

private theorem increment {a b c d : G} (h : a⁻¹ * b = c⁻¹ * d) :
    (FreeGroup.of (c * a⁻¹) * FreeGroup.of a)⁻¹ * (FreeGroup.of (d * b⁻¹) * FreeGroup.of b) =
      (FreeGroup.of a)⁻¹ * FreeGroup.of b := by
  have he : d * b⁻¹ = c * a⁻¹ := by
    rw [inv_mul_eq_iff_eq_mul.mp h.symm, ← mul_assoc c, mul_inv_cancel_right]
  rw [he, mul_inv_rev, mul_assoc, inv_mul_cancel_left]

/-- On a family of multiplicity at most two, chart values lift to the free group
while preserving equal increments between points in any overlap. -/
theorem liftCharts (U : Fin m → Set X) (g : Fin m → X → G)
    (ho : ∀ x, {i | x ∈ U i}.ncard ≤ 1 + 1) :
    ∃ k : Fin m → X → FreeGroup G,
      (∀ i x, x ∈ U i → FreeGroup.lift id (k i x) = g i x) ∧
      ∀ i j x y, x ∈ U i → x ∈ U j → y ∈ U i → y ∈ U j →
        (g i y)⁻¹ * g i x = (g j y)⁻¹ * g j x →
        (k i y)⁻¹ * k i x = (k j y)⁻¹ * k j x := by
  classical
  rcases isEmpty_or_nonempty (Fin m) with he | he
  · exact ⟨isEmptyElim, fun i ↦ isEmptyElim i, fun i ↦ isEmptyElim i⟩
  let pick (s : Set (Fin m)) := if h : s.Nonempty then h.choose else Classical.arbitrary _
  have hp (s : Set (Fin m)) (h : s.Nonempty) : pick s ∈ s := by
    rw [show pick s = h.choose from dite_eq_left h]
    exact h.choose_spec
  let a (x : X) := pick {i | x ∈ U i}
  let k (i : Fin m) (x : X) :=
    FreeGroup.of (g i x * (g (a x) x)⁻¹) * FreeGroup.of (g (a x) x)
  refine ⟨k, fun i x _ ↦ ?_, ?_⟩
  · simp [k]
  intro i j x y hix hjx hiy hjy h
  by_cases hij : i = j
  · rw [hij]
  have pair {z : X} (hi : z ∈ U i) (hj : z ∈ U j) : a z = pick {i, j} := by
    apply congrArg pick
    symm
    exact eq_of_subset_of_ncard_le (insert_subset hi (singleton_subset_iff.mpr hj))
      ((ncard_pair hij).symm ▸ ho z) (toFinite _)
  dsimp only [k]
  rw [pair hix hjx, pair hiy hjy]
  rcases mem_insert_iff.mp (hp {i, j} (insert_nonempty ..)) with h' | h'
  · rw [h']
    exact (increment rfl).trans (increment h).symm
  · rw [mem_singleton_iff.mp h']
    exact (increment h.symm).trans (increment rfl).symm

end TopologyByExample.FreeCharts

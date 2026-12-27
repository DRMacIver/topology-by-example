/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fintype.Basic
public import Mathlib.Logic.Equiv.Fin.Rotate
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# The finite cyclic index set for a signed itinerary

Number the edges starting at zero. Equality across consecutive
indices propagates even when the comparison is omitted at one
edge, by summing around the cycle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.JonesGraph

/-- A nonempty finite set of edge indices. -/
abbrev Edge (n : ℕ) := Fin (n + 1)

variable {n : ℕ}

/-- Predecessor with wraparound. -/
def prev (n : ℕ) : Equiv.Perm (Edge n) := (finRotate (n + 1)).symm

@[simp] theorem prev_zero : prev n 0 = Fin.last n :=
  (Equiv.symm_apply_eq _).mpr finRotate_last.symm

@[simp] theorem prev_succ (i : Fin n) : prev n i.succ = i.castSucc :=
  (Equiv.symm_apply_eq _).mpr (finRotate_of_lt i.isLt).symm

theorem all_edges {P : Edge n → Prop} (k : Edge n) (he : ∀ i, i ≠ k → (P i ↔ P (prev n i)))
    {j : Edge n} (hj : P j) : ∀ i, P i := by
  classical
  let f (i : Edge n) : ℕ := if P i then 1 else 0
  have h (i) (hi : i ≠ k) : f i = f (prev n i) := by simp [f, he i hi]
  have ht : f k = f (prev n k) := by
    have hs : ∑ i, f (prev n i) = ∑ i, f i := Equiv.sum_comp (prev n) f
    rw [← Finset.add_sum_erase _ (fun i ↦ f (prev n i)) (Finset.mem_univ k),
      ← Finset.add_sum_erase _ f (Finset.mem_univ k)] at hs
    have heq : ∑ i ∈ Finset.univ.erase k, f i = ∑ i ∈ Finset.univ.erase k, f (prev n i) :=
      Finset.sum_congr rfl fun i hi ↦ h i (Finset.mem_erase.mp hi).1
    rw [heq] at hs
    exact (add_right_cancel hs).symm
  have hf (i) : f i = f (prev n i) := by
    by_cases hi : i = k
    · exact hi.symm ▸ ht
    exact h i hi
  have hall (i : Edge n) : f i = f 0 := by
    induction i using Fin.induction with
    | zero => rfl
    | succ i ih => rw [hf, prev_succ, ih]
  intro i
  have hi : f i = f j := (hall i).trans (hall j).symm
  simpa [f, hj] using hi

end TopologyByExample.JonesGraph

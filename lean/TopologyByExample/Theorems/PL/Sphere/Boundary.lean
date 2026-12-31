/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Sphere.Step
public import TopologyByExample.Theorems.PL.Realization.Lower

/-!
# The realization of a simplex boundary is a sphere

Removing a vertex from a simplex boundary leaves the opposite simplex,
a cone on the boundary of that simplex. Induct on the number of vertices,
starting with the empty boundary of a point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

variable {V : Type*} [Fintype V] {s : Finset V} {n : ℕ}

/-- The boundary of a simplex on n + 1 vertices realizes as the unit
sphere in n coordinates. For n = 0 both spaces are empty. -/
theorem simplexBoundary_sphere (hs : s.card = n + 1) :
    Nonempty (Realization (simplexBoundary s) ≃ₜ Metric.sphere (0 : Fin n → ℝ) 1) := by
  classical
  induction n generalizing s with
  | zero =>
    have : IsEmpty (Realization (simplexBoundary s)) := by
      refine ⟨fun x ↦ ?_⟩
      obtain ⟨hne, hlt⟩ := mem_simplexBoundary.mp x.support_mem
      have := card_pos.mpr hne
      have := card_lt_card hlt
      omega
    exact ⟨Homeomorph.empty⟩
  | succ n ih =>
    obtain ⟨v, hv⟩ := card_pos.mp (show 0 < s.card by omega)
    have hvK : {v} ∈ simplexBoundary s := by
      refine ⟨singleton_nonempty _, singleton_subset_iff.mpr hv, fun h ↦ ?_⟩
      have hle := card_le_card h
      rw [card_singleton] at hle
      omega
    apply sphere_of_link hvK (simplexBoundary_hasConicalDeletions s v hvK)
    rw [link_simplexBoundary hv]
    exact ih (by rw [card_erase_of_mem hv, hs, Nat.add_sub_cancel])

end TopologyByExample.PL

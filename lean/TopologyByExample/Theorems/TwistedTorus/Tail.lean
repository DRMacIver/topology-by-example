/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Plane
import Mathlib.Algebra.BigOperators.Fin

/-!
# Deleting the zeroth coordinate of a zero-sum vector

For both the real hyperplane and its integral lattice, the omitted
coordinate is the negative sum of those remaining.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

variable (R : Type*) [CommRing R] (n : ℕ)

/-- Coordinates on the zero-sum submodule obtained by deleting the first entry. -/
def tailEquiv : zeroSum (Fin (n + 1)) R ≃ₗ[R] (Fin n → R) where
  toFun x i := x.val i.succ
  invFun v := ⟨Fin.cons (-∑ i, v i) v, by
    change ∑ i : Fin (n + 1), (Fin.cons (-∑ i, v i) v : Fin (n + 1) → R) i = 0
    simp [Fin.sum_univ_succ]⟩
  left_inv x := by
    ext i
    cases i using Fin.cases with
    | zero =>
      have h := sum_zero x
      rw [Fin.sum_univ_succ] at h
      exact (eq_neg_of_add_eq_zero_left h).symm
    | succ => rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- Euclidean coordinates on the real hyperplane. -/
def euclidean : Plane (Fin (n + 1)) ≃L[ℝ] (Fin n → ℝ) :=
  (tailEquiv ℝ n).toContinuousLinearEquiv

theorem euclidean_embed (z : Lattice (Fin (n + 1))) (i : Fin n) :
    euclidean n (embed z) i = (tailEquiv ℤ n z i : ℝ) := rfl

end TopologyByExample.TwistedTorus

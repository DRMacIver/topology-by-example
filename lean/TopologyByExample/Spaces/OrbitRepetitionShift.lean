/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionPermutations
public import TopologyByExample.Spaces.OrbitRepetitionCompact
public import Mathlib.Logic.Equiv.Nat

/-!
# A shift on the repetition space

Index coordinates by the integers and translate one step. This defines
an infinite-order homeomorphism and a derangement whenever there is
more than one orbit in the factor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open Equiv Function

variable {X : Type*} [TopologicalSpace X]

/-- Transport translation on the integers to the natural numbers. -/
def shift : Equiv.Perm ℕ :=
  intEquivNat.symm.trans ((Equiv.addRight (1 : ℤ)).trans intEquivNat)

theorem shift_apply (k : ℤ) : shift (intEquivNat k) = intEquivNat (k + 1) := by
  simp [shift]

theorem iterate_shift (x : Space X) (n : ℕ) (k : ℤ) :
    (((permute shift : Space X → Space X)^[n]) x).val (intEquivNat k) =
      x.val (intEquivNat (k + n)) := by
  induction n generalizing k with
  | zero => simp
  | succ n ih =>
    rw [iterate_succ_apply', permute_apply, shift_apply, ih]
    simp [add_assoc, add_comm (1 : ℤ)]

/-- No positive iterate is the identity when two different values are available. -/
theorem not_torsion [Nonempty (Space X)] [Nontrivial X] :
    ¬ TorsionHomeomorphismGroup (Space X) := by
  intro h
  obtain ⟨n, hn, he⟩ := h.out (permute shift)
  have hi : intEquivNat (0 + n) = intEquivNat 0 := by
    apply project_injective (X := X)
    funext x
    exact (iterate_shift x n 0).symm.trans
      (congrArg (project (intEquivNat 0)) (congrFun he x))
  have := intEquivNat.injective hi
  omega

/-- A fixed point of translation has the same value at every coordinate. -/
theorem constant_of_shift {x : Space X} (h : permute shift x = x) :
    ∀ i, x.val i = x.val (intEquivNat 0) := by
  have step (k : ℤ) : x.val (intEquivNat (k + 1)) = x.val (intEquivNat k) := by
    rw [← shift_apply, ← permute_apply, h]
  intro i
  obtain ⟨k, rfl⟩ := intEquivNat.surjective i
  induction k using Int.induction_on with
  | zero => rfl
  | succ n ih => exact (step n).trans ih
  | pred n ih =>
    have he := step (-(n : ℤ) - 1)
    rw [sub_add_cancel] at he
    exact he.symm.trans ih

/-- If the factor has several orbits the shift has no fixed point. -/
theorem no_fixed_point (h : ¬ HomogeneousSpace X) :
    ¬ HomeomorphismFixedPointProperty (Space X) := by
  intro hp
  obtain ⟨x, hx⟩ := hp.out (permute shift)
  exact h (homogeneous_of_tail x.property finite_empty (a := x.val (intEquivNat 0))
    fun i _ ↦ constant_of_shift hx i)

end TopologyByExample.OrbitRepetition

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Logic.Equiv.Nat

/-!
# Interleaving sequences and turning two factors

A quarter turn can be written as three shears. Turning on their coefficients
together gives a path of invertible linear maps from the identity to the
quarter turn. Both the maps and their inverses vary continuously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Banach.Frechet

/-- The countable product of real lines. -/
abbrev Lines := ℕ → ℝ

variable {E : Type*} [TopologicalSpace E]

local notation "Seqs" => (ℕ → E)

/-- Split a sequence into its first term and its remaining terms. -/
def split : Seqs ≃ₜ E × Seqs where
  toFun x := (x 0, fun n ↦ x (n + 1))
  invFun u n := Nat.casesOn n u.1 u.2
  left_inv x := funext fun n ↦ by cases n <;> rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_apply 0).prodMk (continuous_pi fun n ↦ continuous_apply (n + 1))
  continuous_invFun := continuous_pi fun n ↦ by
    cases n with
    | zero => exact continuous_fst
    | succ n => exact (continuous_apply n).comp continuous_snd

/-- Interleave the two sequences into even and odd positions. -/
def interleave : Seqs × Seqs ≃ₜ Seqs :=
  Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
    (Homeomorph.piCongrLeft (Y := fun _ ↦ E) Equiv.natSumNatEquivNat)

theorem interleave_even (x y : Seqs) (n : ℕ) : interleave (x, y) (2 * n) = x n := by
  rw [interleave, Homeomorph.trans_apply, show 2 * n = Equiv.natSumNatEquivNat
    (Sum.inl n) from rfl, Homeomorph.piCongrLeft_apply_apply]
  rfl

theorem interleave_odd (x y : Seqs) (n : ℕ) : interleave (x, y) (2 * n + 1) = y n := by
  rw [interleave, Homeomorph.trans_apply, show 2 * n + 1 = Equiv.natSumNatEquivNat
    (Sum.inr n) from rfl, Homeomorph.piCongrLeft_apply_apply]
  rfl

/-- Removing the leading term of an interleaving exchanges the two streams. -/
theorem split_interleave (x y : Seqs) :
    split (interleave (x, y)) = (x 0, interleave (y, (split x).2)) := by
  refine Prod.ext (interleave_even x y 0) (funext fun i ↦ ?_)
  change interleave (x, y) (i + 1) = interleave (y, (split x).2) i
  obtain ⟨a, rfl⟩ := Equiv.natSumNatEquivNat.surjective i
  cases a with
  | inl n =>
    change interleave (x, y) (2 * n + 1) = interleave (y, (split x).2) (2 * n)
    rw [interleave_odd, interleave_even]
  | inr n =>
    change interleave (x, y) (2 * n + 1 + 1) = interleave (y, (split x).2) (2 * n + 1)
    rw [show 2 * n + 1 + 1 = 2 * (n + 1) by omega, interleave_even, interleave_odd]
    rfl

variable [AddCommGroup E] [Module ℝ E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

/-- Add a multiple of the second sequence to the first. -/
def shear (t : ℝ) : Seqs × Seqs ≃ₜ Seqs × Seqs where
  toFun u := (u.1 + t • u.2, u.2)
  invFun u := (u.1 - t • u.2, u.2)
  left_inv _ := by simp
  right_inv _ := by simp

/-- A continuous path of automorphisms exchanging two factors up to sign. -/
def turn (t : ℝ) : Seqs × Seqs ≃ₜ Seqs × Seqs :=
  let e := Homeomorph.prodComm Seqs Seqs
  (shear t).trans <| e.trans <| (shear t).symm.trans <| e.trans (shear t)

theorem turn_zero (u : Seqs × Seqs) : turn 0 u = u := by
  simp [turn, shear]

theorem turn_one (x y : Seqs) : turn 1 (x, y) = (y, -x) := by
  ext <;> simp [turn, shear]

theorem continuous_turn : Continuous fun p : ℝ × (Seqs × Seqs) ↦ turn p.1 p.2 := by
  change Continuous fun p : ℝ × (Seqs × Seqs) ↦
    let a := p.2.1 + p.1 • p.2.2
    let b := p.2.2 - p.1 • a
    (a + p.1 • b, b)
  fun_prop

theorem continuous_turn_symm : Continuous fun p : ℝ × (Seqs × Seqs) ↦ (turn p.1).symm p.2 := by
  change Continuous fun p : ℝ × (Seqs × Seqs) ↦
    let a := p.2.1 - p.1 • p.2.2
    let b := p.2.2 + p.1 • a
    (a - p.1 • b, b)
  fun_prop

end TopologyByExample.Banach.Frechet

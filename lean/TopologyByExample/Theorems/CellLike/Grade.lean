/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.NormalForm

/-!
# Degree components of cochains

Cochains are allowed to be inhomogeneous, so take components by projecting
to the simplices of a given dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X Y : SSet.{0}} {m n : ℕ} {b c : Co X}

/-- Projection onto one degree. -/
def part (n : ℕ) : Co X →ₗ[F] Co X where
  toFun a x := if x.dim = n then a x else 0
  map_add' a t := by funext x; by_cases h : x.dim = n <;> simp [h]
  map_smul' a t := by funext x; by_cases h : x.dim = n <;> simp [h]

theorem part_apply (n : ℕ) (b : Co X) (x : X.S) :
    part n b x = if x.dim = n then b x else 0 := rfl

theorem part_here (b : Co X) (x : X.S) : part x.dim b x = b x :=
  ite_eq_left rfl

theorem part_mk (b : Co X) (x : X _⦋n⦌) : part n b (.mk x) = b (.mk x) :=
  part_here b (.mk x)

theorem pure_part (n : ℕ) (b : Co X) : Pure n (part n b) :=
  fun _ hx ↦ ite_eq_right hx

theorem Pure.part_eq (h : Pure n c) : part n c = c := by
  funext x
  rw [part_apply]
  split
  · rfl
  · exact (h _ ‹_›).symm

theorem Pure.part_zero (h : Pure n c) (hne : m ≠ n) : part m c = 0 := by
  funext x
  rw [part_apply]
  split
  · exact h _ fun e ↦ hne (Eq.trans (Eq.symm ‹_›) e)
  · rfl

theorem Pure.add (h : Pure n c) (hb : Pure n b) : Pure n (c + b) := by
  intro x hx
  rw [Pi.add_apply, h _ hx, hb _ hx, add_zero]

theorem Nrm.add (h : Nrm c) (hb : Nrm b) : Nrm (c + b) := by
  intro x hx
  rw [Pi.add_apply, h _ hx, hb _ hx, add_zero]

theorem part_d (n : ℕ) (c : Co X) : part (n + 1) (d c) = d (part n c) := by
  funext x
  by_cases hx : x.dim = n + 1
  · rw [← hx, part_here]
    refine d_eq_on x fun y hy ↦ ?_
    rw [part_apply, ite_eq_left (Nat.succ.inj (hy.trans hx))]
  · rw [part_apply, ite_eq_right hx, (pure_part n c).d _ hx]

theorem part_zero_d (c : Co X) : part 0 (d c) = 0 := by
  funext x
  obtain ⟨k, t, rfl⟩ := x.mk_surjective
  cases k with
  | zero => rw [part_mk, d_vertex]; rfl
  | succ k => exact pure_part _ _ _ (Nat.succ_ne_zero k)

theorem part_pull (n : ℕ) (f : X ⟶ Y) (c : Co Y) :
    part n (pull f c) = pull f (part n c) := rfl

theorem part_lower (n m : ℕ) (c : Co X) : part n (lower m c) = lower m (part (n + 1) c) := by
  funext x
  rw [part_apply]
  by_cases h : m ≤ x.dim
  · simp [lower, h, part_apply]
  · simp [lower, h]

theorem part_correct (n m : ℕ) (c : Co X) :
    part n (correct m c) = correct m (part n c) := by
  change part n (c + d (lower m c) + lower m (d c)) =
    part n c + d (lower m (part n c)) + lower m (d (part n c))
  rw [map_add, map_add, part_lower, part_d]
  cases n with
  | zero =>
    have hz : lower m (part 0 c) = 0 := by
      funext x
      by_cases h : m ≤ x.dim
      · simp [lower, h, part_apply]
      · simp [lower, h]
    rw [part_zero_d, hz, map_zero]
  | succ n => rw [part_d, part_lower]

theorem part_pass (n m : ℕ) (c : Co X) : part n (pass m c) = pass m (part n c) := by
  induction m with
  | zero => rfl
  | succ m ih => rw [pass_step, part_correct, ih, pass_step]

theorem part_normCo (n : ℕ) (c : Co X) : part n (normCo c) = normCo (part n c) := by
  funext x
  by_cases h : x.dim = n
  · subst n
    rw [part_here, ← pass_norm c x (Nat.lt_succ_self _),
      ← pass_norm (part _ c) x (Nat.lt_succ_self _), ← part_pass, part_here]
  · rw [part_apply, ite_eq_right h, (pure_part _ _).on_normCo _ h]

end TopologyByExample.CellLike

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Constructions
import Mathlib.Logic.Function.Iterate
import Mathlib.Data.Nat.Find
import Mathlib.Tactic.TypeStar

/-!
# A Cantor homeomorphism with just one periodic point

Over the field with two elements, multiplying a formal power series
by 1 + X is a continuous automorphism of its additive group. Its only
periodic point is zero. We work directly with the coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

namespace CantorDifference

/-- Take successive differences, with the initial bit unchanged. -/
def difference (x : ℕ → Bool) : ℕ → Bool
  | 0 => x 0
  | n + 1 => x (n + 1) ^^ x n

/-- Restore the original sequence by partial sums modulo two. -/
def partialSums (x : ℕ → Bool) : ℕ → Bool
  | 0 => x 0
  | n + 1 => x (n + 1) ^^ partialSums x n

private theorem cancel : ∀ a b : Bool, ((a ^^ b) ^^ b) = a := by decide

private theorem continuous_sum {X : Type*} [TopologicalSpace X]
    {f g : X → Bool} (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x ↦ f x ^^ g x) :=
  (continuous_of_discreteTopology (f := fun p : Bool × Bool ↦ p.1 ^^ p.2)).comp (hf.prodMk hg)

/-- Successive differences give a homeomorphism of Cantor space. -/
def homeomorph : (ℕ → Bool) ≃ₜ (ℕ → Bool) where
  toFun := difference
  invFun := partialSums
  left_inv x := by
    funext n
    induction n with
    | zero => rfl
    | succ n ih => rw [partialSums, difference, ih, cancel]
  right_inv x := by
    funext n
    cases n with
    | zero => rfl
    | succ n => rw [difference, partialSums, cancel]
  continuous_toFun := continuous_pi fun n ↦ by
    cases n with
    | zero => exact continuous_apply 0
    | succ n => exact continuous_sum (continuous_apply (n + 1)) (continuous_apply n)
  continuous_invFun := continuous_pi fun n ↦ by
    induction n with
    | zero => exact continuous_apply 0
    | succ n ih => exact continuous_sum (continuous_apply (n + 1)) ih

theorem fixes_zero : homeomorph (fun _ ↦ false) = (fun _ ↦ false) :=
  funext fun n ↦ by cases n <;> rfl

private def Step (f : (ℕ → Bool) → ℕ → Bool) (k : ℕ) : Prop :=
  (∀ x i, i < k → f x i = x i) ∧ ∀ x i, f x (i + k) = (x (i + k) ^^ x i)

variable {f : (ℕ → Bool) → ℕ → Bool} {k : ℕ}

/-- Squaring doubles the lag, as the two middle terms cancel. -/
private theorem double (h : Step f k) : Step (f^[2]) (k + k) := by
  have hc : ∀ a b c : Bool, ((a ^^ b) ^^ (b ^^ c)) = (a ^^ c) := by decide
  constructor
  · intro x i hi
    change f (f x) i = x i
    by_cases hs : i < k
    · rw [h.1 _ _ hs, h.1 _ _ hs]
    obtain ⟨j, rfl⟩ : ∃ j, i = j + k := ⟨i - k, by omega⟩
    rw [h.2, h.2, h.1 _ j (by omega), cancel]
  intro x i
  change f (f x) (i + (k + k)) = _
  rw [← Nat.add_assoc, h.2, h.2, h.2, hc]

private theorem toggle (h : Step f k) (hk : 0 < k) {x : ℕ → Bool}
    (hx : ∃ i, x i = true) (n : ℕ) : f^[2 * n + 1] x ≠ x := by
  let m := Nat.find hx
  have hm : x m = true := Nat.find_spec hx
  have he (t : ℕ) : ∀ i ≤ m, f^[t] x i = x i := by
    induction t with
    | zero => exact fun i _ ↦ rfl
    | succ t ih =>
      intro i hi
      rw [iterate_succ_apply']
      by_cases hs : i < k
      · rw [h.1 _ _ hs, ih i hi]
      obtain ⟨j, rfl⟩ : ∃ j, i = j + k := ⟨i - k, by omega⟩
      have hj : j < m := by omega
      have hz := Bool.eq_false_iff.mpr (Nat.find_min hx hj)
      rw [h.2, ih _ hi, ih _ hj.le, hz, Bool.xor_false]
  have ht (t : ℕ) : f^[t + 1] x (m + k) = !f^[t] x (m + k) := by
    rw [iterate_succ_apply', h.2, he _ _ le_rfl, hm, Bool.xor_true]
  have ho : f^[2 * n + 1] x (m + k) = !x (m + k) := by
    induction n with
    | zero => exact ht 0
    | succ n ih =>
      rw [show 2 * (n + 1) + 1 = 2 * n + 1 + 1 + 1 by omega, ht, ht, ih, Bool.not_not]
  intro eq
  exact (Bool.not_eq_self _).mp (ho.symm.trans (congrFun eq _))

/-- Every nonzero sequence has infinite orbit. -/
theorem aperiodic {x : ℕ → Bool} (hx : ∃ i, x i = true)
    (n : ℕ) (hn : 0 < n) : homeomorph^[n] x ≠ x := by
  suffices ∀ (f : (ℕ → Bool) → ℕ → Bool) (k : ℕ), Step f k → 0 < k → f^[n] x ≠ x from
    this homeomorph 1 ⟨by
      intro _ i hi
      obtain rfl : i = 0 := by omega
      rfl, fun _ _ ↦ rfl⟩ (by decide)
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro f k hf hk
    by_cases he : n % 2 = 0
    · rw [show n = 2 * (n / 2) by omega, iterate_mul]
      exact ih (n / 2) (by omega) (by omega) _ _ (double hf) (by omega)
    rw [show n = 2 * (n / 2) + 1 by omega]
    exact toggle hf hk hx _

/-- The zero sequence is the only periodic point of the successive difference map. -/
theorem periodic_iff (x : ℕ → Bool) :
    (∃ n : ℕ, 0 < n ∧ homeomorph^[n] x = x) ↔ x = fun _ ↦ false := by
  constructor
  · rintro ⟨n, hn, he⟩
    by_contra hx
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hx
    exact aperiodic ⟨i, Bool.eq_true_of_not_eq_false hi⟩ n hn he
  · rintro rfl
    exact ⟨1, Nat.one_pos, fixes_zero⟩

end CantorDifference

end TopologyByExample.Independence

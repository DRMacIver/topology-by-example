/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Spectral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Prescriptions on distinct signs

A finite prescription has absolute coefficient sum at most one. For distinct
labels its indicator is independent of every test unchanged by flipping
these signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

variable {ι β : Type*}
  {s : Finset β} {x : β → ι} {e : β → Bool} {f : (ι → Bool) → ℝ}

/-- The indicator of a specified assignment on the given coordinates. -/
def mask (s : Finset β) (x : β → ι) (e : β → Bool) (z : ι → Bool) : ℝ :=
  bit (∀ i ∈ s, z (x i) = e i)

/-- Its mean under independent signs, for distinct coordinates. -/
def prob (n : ℕ) : ℝ := 1 / 2 ^ n

theorem prob_pos (n : ℕ) : 0 < prob n := by unfold prob; positivity

theorem prob_anti : Antitone prob := by
  intro a b hab
  exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hab)

theorem prob_le (n : ℕ) : prob n ≤ 1 := by simpa [prob] using prob_anti (Nat.zero_le n)

theorem prob_add (n m : ℕ) : prob (n + m) = prob n * prob m := by
  simp [prob, pow_add, mul_comm]

theorem mask_insert [DecidableEq β] (s : Finset β) (x : β → ι) (e : β → Bool)
    (i : β) (z : ι → Bool) :
    mask (insert i s) x e z = bit (z (x i) = e i) * mask s x e z := by
  simp only [mask, Finset.forall_mem_insert]
  by_cases h : z (x i) = e i <;> simp [h]

theorem mask_prod (s : Finset β) (x : β → ι) (e : β → Bool) (z : ι → Bool) :
    mask s x e z = ∏ i ∈ s, bit (z (x i) = e i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [mask]
  | @insert i s hi ih => rw [mask_insert, Finset.prod_insert hi, ih]

variable [DecidableEq ι] [Fintype ι]

theorem limited_bit (i : ι) (ε : Bool) : Limited (fun z ↦ bit (z i = ε)) 1 1 := by
  have he : (fun z : ι → Bool ↦ bit (z i = ε)) =
      (fun z ↦ 1 / 2 + (sign ε / 2) * char {i} z) := by
    funext z
    cases ε <;> cases h : z i <;> simp [h, sign] <;> norm_num
  rw [he]
  have h := (Limited.const (ι := ι) (1/2) 1).add ((Limited.monomial {i}).scale (sign ε / 2))
  norm_num [abs_div] at h
  simpa only [char_singleton] using h

theorem limited_mask (s : Finset β) (x : β → ι) (e : β → Bool) :
    Limited (mask s x e) s.card 1 := by
  rw [show mask s x e = _ from funext (mask_prod s x e)]
  simpa using Limited.prod s (fun i z ↦ bit (z (x i) = e i)) (fun i _ ↦ limited_bit (x i) (e i))

omit [Fintype ι] in
theorem mask_unchanged {a : ι} (h : ∀ i ∈ s, x i ≠ a) (e : β → Bool) (z : ι → Bool) :
    mask s x e (flip a z) = mask s x e z := by
  rw [mask_prod, mask_prod]
  exact Finset.prod_congr rfl fun i hi ↦ by rw [flip_other _ (h i hi)]

theorem avg_bit_mul (i : ι) (e : Bool) (hf : ∀ z, f (flip i z) = f z) :
    (fair ι).avg (fun z ↦ bit (z i = e) * f z) = (fair ι).avg f * (1/2) := by
  let g z := bit (z i = e) * f z
  have he : (fun z ↦ g (flip i z) + g z) = f := by
    funext z
    unfold g
    rw [hf, flip_apply]
    cases h : z i <;> cases e <;> simp
  have hh := congrArg (fair ι).avg he
  rw [Mass.avg_add, avg_flip] at hh
  change (fair ι).avg g = _
  linarith

theorem avg_mask_mul (e : β → Bool) (hx : Set.InjOn x s)
    (hf : ∀ i ∈ s, ∀ z, f (flip (x i) z) = f z) :
    (fair ι).avg (fun z ↦ mask s x e z * f z) = prob s.card * (fair ι).avg f := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [mask, prob]
  | @insert i s hi ih =>
    have hs j (hj : j ∈ s) : j ∈ insert i s := Finset.mem_insert_of_mem hj
    have hne (j) (hj : j ∈ s) : x j ≠ x i :=
      fun he ↦ hi (hx (hs j hj) (Finset.mem_insert_self ..) he ▸ hj)
    have hh (z) : mask s x e (flip (x i) z) * f (flip (x i) z) = mask s x e z * f z := by
      rw [mask_unchanged hne, hf i (Finset.mem_insert_self ..)]
    simp_rw [mask_insert, mul_assoc]
    rw [avg_bit_mul _ _ hh, ih (hx.mono (fun j hj ↦ hs j hj)) (fun j hj ↦ hf _ (hs j hj)),
      Finset.card_insert_of_notMem hi, prob_add, prob]
    simp only [prob, pow_one]
    ring

theorem avg_mask (e : β → Bool) (hx : Set.InjOn x s) :
    (fair ι).avg (mask s x e) = prob s.card := by
  simpa using avg_mask_mul (f := fun _ ↦ 1) e hx (fun _ _ _ ↦ rfl)

/-- The deviation from the fair probability of this mask. -/
def error (s : Finset β) (x : β → ι) (e : β → Bool) (z : ι → Bool) :=
  mask s x e z - prob s.card

theorem limited_error (s : Finset β) (x : β → ι) (e : β → Bool) :
    Limited (error s x e) s.card 2 := by
  have hp : |-prob s.card| ≤ 1 := by
    rw [abs_neg, abs_of_pos (prob_pos _)]
    exact prob_le _
  have h := (limited_mask s x e).add ((Limited.const _ s.card).mono le_rfl hp)
  unfold error
  simpa only [sub_eq_add_neg, one_add_one_eq_two] using h

omit [DecidableEq ι] [Fintype ι] in
theorem abs_error (s : Finset β) (x : β → ι) (e : β → Bool) (z : ι → Bool) :
    |error s x e z| ≤ 1 := by
  have hp := prob_pos s.card
  have hh := prob_le s.card
  rw [error, mask, abs_le]
  by_cases h : ∀ i ∈ s, z (x i) = e i
  · rw [bit_true h]; constructor <;> linarith
  · rw [bit_false h]; constructor <;> linarith

theorem avg_error_mul (e : β → Bool) (hx : Set.InjOn x s)
    (hf : ∀ i ∈ s, ∀ z, f (flip (x i) z) = f z) :
    (fair ι).avg (fun z ↦ error s x e z * f z) = 0 := by
  simp only [error, sub_mul, Mass.avg_sub, Mass.mul_avg, avg_mask_mul e hx hf, sub_self]

end Walsh

end TopologyByExample.Forcing.CaptureSmall

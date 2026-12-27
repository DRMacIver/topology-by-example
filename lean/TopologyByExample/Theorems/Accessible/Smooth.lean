/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Envelope
public import TopologyByExample.Theorems.Accessible.Orientation
import Mathlib.Tactic.Linarith

/-!
# Smoothing preserves the orientation

Subtract the negative envelope from the positive one. The result lies
within two units of the old labels. Any forbidden pair in the new data
would have nearby witnesses with the same forbidden order in the old
walk.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- Real labels tracking a leg, with nearby witnesses for all excursions. -/
structure Smoothed (p : ℕ → ℤ) (N : ℕ) (δ : ℝ) (A : ℕ → ℝ) : Prop where
  /-- The origin stays fixed. -/
  zero : A 0 = 0
  /-- Every label moves by at most two. -/
  near : ∀ i, |A i - p i| ≤ 2
  /-- Neighboring labels are close. -/
  step : ∀ i, |A (i + 1) - A i| ≤ 2 * δ
  /-- A positive label has a nearby higher witness. -/
  pos : ∀ i, 0 < A i → ∃ j, j ≤ i + N ∧ i ≤ j + N ∧ A i ≤ (p j : ℝ) - 2
  /-- A negative label has a nearby lower witness. -/
  neg : ∀ i, A i < 0 → ∃ j, j ≤ i + N ∧ i ≤ j + N ∧ (p j : ℝ) + 2 ≤ A i

/-- The left path cannot rise above the right prefix while the right
path descends below the left prefix. -/
def Ordered (A B : ℕ → ℝ) : Prop :=
  ∀ a b, (∀ i ≤ a, B b < A i) → (∀ j ≤ b, B j < A a) → False

variable {p : ℕ → ℤ} {N : ℕ} {δ : ℝ} {A B : ℕ → ℝ}

private theorem envelope_zero (hp : Paced p N) (ha : Envelope p N δ A) : A 0 = 0 := by
  refine le_antisymm (le_of_not_gt ?_) (ha.nonneg _)
  intro h
  obtain ⟨j, hj, _, he⟩ := ha.witness _ h
  rw [hp.flat j (by omega), Int.cast_zero] at he
  linarith

private theorem envelope_below (hp : Paced p N) (ha : Envelope p N δ A)
    (hb : Envelope (fun i ↦ -p i) N δ B) (i : ℕ) : (p i : ℝ) - 2 ≤ A i - B i := by
  rcases (hb.nonneg i).eq_or_lt with he | hi
  · rw [← he, sub_zero]
    exact ha.lower _
  obtain ⟨j, hj, hj', he⟩ := hb.witness _ hi
  have hu : (p i : ℝ) ≤ p j + 4 := by exact_mod_cast hp.osc i j (by omega) (by omega)
  rw [Int.cast_neg] at he
  linarith [ha.nonneg i]

theorem smooth (hp : Paced p N) (hδ : 0 < δ) (hN : 4 < δ * N) :
    ∃ A, Smoothed p N δ A := by
  obtain ⟨u, hu⟩ := exists_envelope hp hδ hN
  obtain ⟨v, hv⟩ := exists_envelope hp.neg hδ hN
  refine ⟨fun i ↦ u i - v i, ⟨by rw [envelope_zero hp hu, envelope_zero hp.neg hv, sub_zero],
    fun i ↦ ?_, fun i ↦ ?_, fun i hi ↦ ?_, fun i hi ↦ ?_⟩⟩
  · have hh : Envelope (fun i ↦ - -p i) N δ u := by simpa only [neg_neg] using hu
    have hl := envelope_below hp hu hv i
    have hr := envelope_below hp.neg hv hh i
    rw [Int.cast_neg] at hr
    rw [abs_le]
    constructor <;> linarith
  · rw [abs_le]
    constructor <;> linarith [hu.close i (i + 1) (by omega) le_rfl, hu.close (i + 1) i le_rfl
      (by omega), hv.close i (i + 1) (by omega) le_rfl, hv.close (i + 1) i le_rfl (by omega)]
  · obtain ⟨j, hj, hj', he⟩ := hu.witness i (by linarith [hv.nonneg i])
    exact ⟨j, hj, hj', (sub_le_self _ (hv.nonneg i)).trans he⟩
  · obtain ⟨j, hj, hj', he⟩ := hv.witness i (by linarith [hu.nonneg i])
    rw [Int.cast_neg] at he
    exact ⟨j, hj, hj', by linarith [hu.nonneg i]⟩

theorem smooth_ordered {u : ℤ → ℤ} (hu : Slow u (2 * N) 4) (ho : Oriented u)
    (hA : Smoothed (left u) N δ A) (hB : Smoothed (right u) N δ B) : Ordered A B := by
  intro a b ha hb
  have h₁ := ha 0 (Nat.zero_le _)
  have h₂ := hb 0 (Nat.zero_le _)
  rw [hA.zero] at h₁
  rw [hB.zero] at h₂
  obtain ⟨i, hi, _, he⟩ := hA.pos a h₂
  obtain ⟨j, hj, _, he'⟩ := hB.neg b h₁
  have hpi : 2 < left u i := by exact_mod_cast (show 2 < (left u i : ℝ) by linarith)
  have hpj : right u j < -2 := by exact_mod_cast (show (right u j : ℝ) < -2 by linarith)
  apply ho j i
  refine ⟨by omega, by omega, fun k hk ↦ ?_, fun k hk ↦ ?_⟩
  · rcases le_or_gt k b with h | h
    · have hh := hb _ h
      have := (abs_le.mp (hB.near k)).1
      exact_mod_cast (show (right u k : ℝ) < left u i by linarith)
    have := hu.paced.2.osc k j (by omega) (by omega)
    omega
  rcases le_or_gt k a with h | h
  · have hh := ha _ h
    have := (abs_le.mp (hA.near k)).2
    exact_mod_cast (show (right u j : ℝ) < left u k by linarith)
  have := hu.paced.1.osc i k (by omega) (by omega)
  omega

end TopologyByExample.Accessible

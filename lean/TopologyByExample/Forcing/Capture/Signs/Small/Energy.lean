/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Samples
import Mathlib.Tactic.Positivity

/-!
# A common bound for all character correlations

Take two tuples of letters sampled independently over their common group sum. The mean
of the product of the associated tests bounds a high power of the correlation with each
character. When the tests use independent signs, only tuples without an isolated member
can contribute to the expectation of this bound. In particular, no estimate involving
the number of distinct characters is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Mass

variable {α γ : Type*} [Fintype α] [DecidableEq γ] {r : ℕ}
  (m : Mass α) (h : (Fin r → α) → γ)

/-- Product on a sample. -/
def onSample (f : α → ℝ) (a : Fin r → α) : ℝ := ∏ i, f (a i)

omit [Fintype α] in
theorem abs_onSample_le {f : α → ℝ} (hf : ∀ a, |f a| ≤ 1) (a : Fin r → α) :
    |onSample f a| ≤ 1 := by
  rw [onSample, Finset.abs_prod]
  exact Finset.prod_le_one₀ (fun _ _ ↦ abs_nonneg _) fun _ _ ↦ hf _

/-- The common majorant for character correlations. -/
def energy (f : α → ℝ) : ℝ :=
  ((m.sample r).couple h).avg fun p ↦ onSample f p.1 * onSample f p.2

theorem energy_nonneg [Finite γ] (f : α → ℝ) : 0 ≤ m.energy h f :=
  (m.sample r).couple_prod_nonneg h (onSample f)

theorem energy_le {f : α → ℝ} (hf : ∀ a, |f a| ≤ 1) : m.energy h f ≤ 1 := by
  refine le_trans ?_ (((m.sample r).couple h).avg_const (1 : ℝ)).le
  refine ((m.sample r).couple h).mono fun p _ ↦ (le_abs_self _).trans ?_
  rw [abs_mul]
  exact (mul_le_of_le_one_right (abs_nonneg _) (abs_onSample_le hf _)).trans
    (abs_onSample_le hf _)

/-- A character whose product is determined by the observation. -/
theorem power_le_energy [Finite γ] (f g : α → ℝ)
    (hg : ∀ a b, h a = h b → onSample g a * onSample g b = 1) :
    m.avg (fun a ↦ f a * g a) ^ (r * 2) ≤ m.energy h f := by
  have H := (m.sample r).correlation h (onSample f) (onSample g) hg
  rw [pow_mul, ← avg_pow]
  simpa only [energy, onSample, Finset.prod_mul_distrib] using H

variable {ι : Type*} [Fintype ι] (w : Mass ι) (f : ι → α → ℝ)

/-- Centered independent tests have zero contribution whenever one position is isolated. -/
def Vanishes (R : α → α → Prop) (r : ℕ) : Prop :=
  ∀ a b : Fin r → α, ¬ overlap R a → ¬ hits R a b →
    w.avg (fun z ↦ onSample (f z) a * onSample (f z) b) = 0

/-- A small probability of a collision gives a small expected value of the majorant. -/
theorem avg_energy_le [Fintype γ] {R : α → α → Prop} {c : ℝ} (hc : 0 ≤ c)
    (hh : ∀ b, m.avg (fun a ↦ bit (R a b)) ≤ c)
    (hf : ∀ z a, |f z a| ≤ 1) (hv : Vanishes w f R r) :
    w.avg (fun z ↦ m.energy h (f z)) ≤
      r * (r * c) + Fintype.card γ * (r * c) ^ r := by
  let p := (m.sample r).couple h
  let u (z : ι) (a : (Fin r → α) × (Fin r → α)) :=
    onSample (f z) a.1 * onSample (f z) a.2
  let b₁ (a : (Fin r → α) × (Fin r → α)) := bit (overlap R a.1)
  let b₂ (a : (Fin r → α) × (Fin r → α)) := bit (hits R a.1 a.2)
  have h₁ : p.avg b₁ ≤ r * (r * c) :=
    le_trans ((m.sample r).couple_fst h (fun a ↦ bit (overlap R a))).le (m.avg_overlap r hc hh)
  have h₂ : p.avg b₂ ≤ Fintype.card γ * (r * c) ^ r :=
    (m.sample r).couple_le h (by positivity) (fun _ ↦ bit_nonneg _) (m.avg_hits hh)
  refine le_trans ?_ (add_le_add h₁ h₂)
  rw [← avg_add]
  refine le_trans (w.avg_comm p u).le (p.mono ?_)
  rintro ⟨a, b⟩ _
  have hm : w.avg (fun z ↦ onSample (f z) a * onSample (f z) b) ≤ 1 := by
    refine le_trans ?_ (w.avg_const (1 : ℝ)).le
    refine w.mono fun z _ ↦ (le_abs_self _).trans ?_
    rw [abs_mul]
    exact (mul_le_of_le_one_right (abs_nonneg _) (abs_onSample_le (hf z) _)).trans
      (abs_onSample_le (hf z) _)
  change w.avg (fun z ↦ onSample (f z) a * onSample (f z) b) ≤
    bit (overlap R a) + bit (hits R a b)
  by_cases h₁ : overlap R a
  · rw [bit_true h₁]
    exact hm.trans (le_add_of_nonneg_right (bit_nonneg _))
  by_cases h₂ : hits R a b
  · rw [bit_true h₂]
    exact hm.trans (le_add_of_nonneg_left (bit_nonneg _))
  rw [hv a b h₁ h₂, bit_false h₁, bit_false h₂, add_zero]

end Mass

end TopologyByExample.Forcing.CaptureSmall

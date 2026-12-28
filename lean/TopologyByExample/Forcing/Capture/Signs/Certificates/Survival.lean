/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Frequency
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Majorant
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Parity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Positive tests leave many compatible letters

A normalized penalty charges each violation of a residual inequality at
least one. Good signs must pass a single test which includes that penalty,
a penalty for correlations and the indicator for the fixed coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

open Walsh

/-- A positive fraction of the desired mass for signs and further column prescriptions. -/
def quota (b t : ℕ) := prob (b + t + 3)

theorem quota_pos (b t : ℕ) : 0 < quota b t := prob_pos _

theorem quota_le {b t i j : ℕ} (hi : i ≤ b) (hj : j ≤ t) :
    4 * quota b t ≤ prob i * prob (j + 1) := by
  rw [← prob_add, quota, show b + t + 3 = b + t + 1 + 2 by omega, prob_add (b + t + 1),
    show prob 2 = 1 / 4 by norm_num [prob]]
  have := prob_anti (show i + (j + 1) ≤ b + t + 1 by omega)
  linarith

namespace Code.Good

variable {α β ι κ : Type*} [DecidableEq ι] [Fintype α] {u : Code α ι} {q d j r : ℕ}
  {s : Finset β} {x : α → β → κ} {e : β → Bool} {B : α → (κ → Bool) → ℝ}
  {η : ℝ} {z : κ → Bool} {S A D : Finset ι}

/-- The common test for signs and residual tolerances. -/
def test (h : u.Good q d j) (s : Finset β) (x : α → β → κ) (e : β → Bool)
    (B : α → (κ → Bool) → ℝ) (H : (κ → Bool) → ℝ) (η : ℝ) (r : ℕ) (z : κ → Bool) : ℝ :=
  H z - majorant s x e (Mass.onSet h.nonempty) (h.observe r) z / η ^ (r * 2) -
    (Mass.onSet h.nonempty).avg (fun a ↦ B a z) / η

theorem survives [Fintype ι] (h : u.Good q d j)
    (hr : u.Regular q u.live D) (hd : q + D.card ≤ Fintype.card ι)
    (hs : S.card ≤ q) (he : Disjoint S D) (ha : A ⊆ S)
    {b t : ℕ} (hb : s.card ≤ b) (ht : S.card ≤ t)
    {P : α → Prop} (hB : ∀ a ∈ u.live, bit (¬P a) ≤ B a z)
    {H : (κ → Bool) → ℝ} (hH : H z ≤ 1)
    (hw : 0 < h.test s x e B H (quota b t) r z) :
    0 < H z ∧ Many u.live (2 ^ (b + t + 3)) (fun a ↦
      u.Fits S A a ∧ (∀ i ∈ s, z (x a i) = e i) ∧ P a) := by
  let η := quota b t
  have hη : 0 < η := quota_pos _ _
  let m := Mass.onSet h.nonempty
  let E := majorant s x e m (h.observe r) z
  let L := m.avg fun a ↦ B a z
  have hE : 0 ≤ E := m.energy_nonneg _ _
  have hL : 0 ≤ L := by
    refine le_trans (m.avg_nonneg fun a ↦ bit_nonneg (¬P a)) (m.mono fun a hh ↦ ?_)
    exact hB a ((Mass.onSet_pos _ _).mp hh)
  change 0 < H z - E / η ^ (r * 2) - L / η at hw
  have h₁ : 0 ≤ E / η ^ (r * 2) := by positivity
  have h₂ : 0 ≤ L / η := by positivity
  have h₃ : E < η ^ (r * 2) := (div_lt_one (by positivity)).mp (by linarith)
  have h₄ : L < η := (div_lt_one hη).mp (by linarith)
  refine ⟨by linarith, (many_iff h.nonempty (Nat.two_pow_pos _)).mpr ?_⟩
  rw [Nat.cast_pow, Nat.cast_ofNat]
  change η ≤ m.avg _
  have hc := h.fits_bound m hη.le (f := fun a ↦ error s (x a) e z) (r := r) h₃ S A
  simp only [error, sub_mul, Mass.avg_sub, Mass.mul_avg] at hc
  have hmass : 4 * η ≤ prob s.card * m.avg (fun a ↦ bit (u.Fits S A a)) :=
    (quota_le hb ht).trans (mul_le_mul_of_nonneg_left
      (hr.probability h.nonempty hd hs he ha) (prob_pos _).le)
  refine le_trans (b :=
    m.avg (fun a ↦ mask s (x a) e z * bit (u.Fits S A a) - B a z)) ?_ ?_
  · rw [Mass.avg_sub]
    change η ≤ _ - L
    linarith [(abs_le.mp hc).1]
  refine m.mono fun a hh ↦ ?_
  have hu := hB a ((Mass.onSet_pos _ _).mp hh)
  refine le_trans (sub_le_sub_left hu _) ?_
  have hbit (p : Prop) : bit p ≤ 1 := by unfold bit; split <;> simp
  unfold mask
  by_cases h₀ : u.Fits S A a <;> by_cases h₁ : ∀ i ∈ s, z (x a i) = e i <;>
    by_cases h₂ : P a <;> simp [h₀, h₁, h₂, hbit]

end Code.Good

end TopologyByExample.Forcing.CaptureSmall

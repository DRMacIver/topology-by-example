/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Majorant
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Parity
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Restrict
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The degree needed for a light tuple

At fixed order and fixed root bound on individual atom probabilities one
can fix the tuple length in the energy estimate. Then every coefficient
of the common penalty tends uniformly to zero as the block grows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

open Walsh Filter Topology

/-- A tuple long enough to absorb the size of the observation alphabet. -/
def length (q d : ℕ) := 2 ^ d * (4 * q + 2) + 1

/-- A simultaneous bound tending to zero when the block index grows. -/
def decay (b q d j : ℕ) : ℝ :=
  let r := length q d
  let c : ℝ := r * (b * b)
  (r * c + c ^ r) / w d j

theorem decay_zero (b q d : ℕ) : Tendsto (decay b q d) atTop (𝓝 0) := by
  have hw : Tendsto (fun j ↦ (w d j : ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp (w_tendsto d)
  exact tendsto_const_nhds.div_atTop hw

theorem volume_eq {d j : ℕ} (hj : d ≤ j) (q : ℕ) :
    (volume q j : ℝ) * w d j = (w d j : ℝ) ^ length q d := by
  rw [length, pow_succ, pow_mul, ← Nat.cast_pow, w_root hj, ← Nat.cast_pow]
  rfl

namespace Code.Good

variable {α β ι κ : Type*} [DecidableEq ι] [Fintype α] [DecidableEq κ] [Fintype κ]
  {u : Code α ι} {q d D j : ℕ} (h : u.Good q d j)
  (s : Finset β) (x : α → β → κ) (e : β → Bool) {b : ℕ}

theorem majorant_bound (hj : D ≤ j) (hx : ∀ a, Set.InjOn (x a) s)
    (hb : s.card ≤ b)
    (hp : ∀ i ∈ s, ∀ y, (Mass.onSet h.nonempty).avg (fun a ↦ bit (x a i = y)) ≤
      1 / (w D j : ℝ)) (A : Finset κ) :
    |coeff (majorant s x e (Mass.onSet h.nonempty) (h.observe (length q D))) A| ≤
      decay b q D j := by
  let r := length q D
  let c : ℝ := r * (b * b)
  let W : ℝ := w D j
  have hw : 0 < W := by unfold W; exact_mod_cast w_pos _ _
  have hc : 0 ≤ c := by unfold c; positivity
  have hu : (Fintype.card u.book : ℝ) ≤ volume q j := by
    rw [Fintype.card_coe]
    exact_mod_cast h.size
  have ht : (r : ℝ) * (s.card * (s.card * (1 / W))) ≤ c / W := by
    have hh : (s.card : ℝ) ≤ b := by exact_mod_cast hb
    unfold c
    rw [← mul_div_assoc, mul_one, mul_div_assoc, mul_div_assoc]
    gcongr
  refine (coeff_majorant s x e _ _ hx (by positivity) hp A).trans ?_
  refine le_trans (add_le_add (mul_le_mul_of_nonneg_left ht (Nat.cast_nonneg r))
    (mul_le_mul hu (pow_le_pow_left₀ (by positivity) ht r) (by positivity)
      (Nat.cast_nonneg _))) ?_
  change _ ≤ ((r : ℝ) * c + c ^ r) / W
  rw [← mul_div_assoc, add_div, div_pow]
  refine add_le_add le_rfl (le_of_eq ?_)
  have hv : (volume q j : ℝ) * W = W ^ r := volume_eq hj q
  rw [← mul_div_assoc, div_eq_div_iff (by positivity) hw.ne']
  rw [← hv]
  ring

end Code.Good

end TopologyByExample.Forcing.CaptureSmall

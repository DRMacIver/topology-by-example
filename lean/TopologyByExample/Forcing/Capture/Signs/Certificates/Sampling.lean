/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Restrict
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Scales
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Sparse
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Balanced samples at all sufficiently late places

The full table has polynomial size in the number of columns. Hence a sample of
length any fixed positive root of that number gives simultaneous concentration on
all nonconstant characters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

open CreatureQSet Filter Real

private theorem tail_bound (a : ℕ) :
    ∀ᶠ K : ℝ in atTop, K ^ a * (2 * exp (-(K ^ 64 * (1 / K ^ 16) ^ 2 / 2))) < 1 := by
  have ht := (tendsto_pow_mul_exp_neg_atTop_nhds_zero a).eventually
    (gt_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num))
  filter_upwards [ht, eventually_ge_atTop (2 : ℝ)] with K h hk
  have hh : K ^ 64 * (1 / K ^ 16) ^ 2 / 2 = K ^ 32 / 2 := by
    rw [div_pow, one_pow, ← pow_mul]
    field_simp
  rw [hh]
  have hle : K ≤ K ^ 32 / 2 := by
    have hp := pow_le_pow_right₀ (show 1 ≤ K by linarith) (show 2 ≤ 32 by decide)
    nlinarith
  have he := exp_le_exp.mpr (neg_le_neg hle)
  change K ^ a * exp (-K) < 1 / 2 at h
  nlinarith [mul_le_mul_of_nonneg_left he (show 0 ≤ K ^ a by positivity)]

theorem sample_bound (q : ℕ) :
    ∀ᶠ j in atTop, (volume q j : ℝ) *
      (2 * exp (-(w q j * (1 / (w (q + 6) j : ℝ) ^ 16) ^ 2 / 2))) < 1 := by
  have h := (tendsto_natCast_atTop_atTop (R := ℝ)).comp (w_tendsto (q + 6))
  filter_upwards [h.eventually (tail_bound (2 ^ (q + 6) * (4 * q + 2))),
    eventually_ge_atTop (q + 6)] with j hj hq
  have he : w q j = w (q + 6) j ^ 64 := (w_pow 6 hq).symm
  have ht : volume q j = w (q + 6) j ^ (2 ^ (q + 6) * (4 * q + 2)) := by
    rw [pow_mul, w_root hq]
    rfl
  rw [ht, he, Nat.cast_pow, Nat.cast_pow]
  exact hj

namespace Table

variable {G : Type*} [AddCommGroup G] [Fintype G] (T : Table G)

/-- All nonconstant characters of the sample have absolute bias at most `t`. -/
theorem sample {r : ℕ} (hr : 0 < r) {t : ℝ} (ht : 0 ≤ t)
    (hb : Fintype.card G * (2 * exp (-(r * t ^ 2 / 2))) < 1) :
    ∃ u : Fin r → G, T.Quiet (Mass.onSet (Finset.univ_nonempty_iff.mpr
      (Fin.pos_iff_nonempty.mp hr))) u {0} t := by
  classical
  let I := {a : G // a ≠ 0}
  have hi : (Fintype.card I : ℝ) ≤ Fintype.card G := by
    exact_mod_cast Fintype.card_le_of_injective (Subtype.val : I → G) Subtype.val_injective
  obtain ⟨u, hu⟩ := (Mass.uniform G).short_list (fun i : I ↦ T.val i.val)
    (fun i ↦ T.sign i.val) (fun i ↦ T.balanced i.property) r ht
    ((mul_le_mul_of_nonneg_right hi (by positivity)).trans_lt hb)
  refine ⟨u, fun a ha ↦ ?_⟩
  rw [bias, Mass.avg_onSet, Finset.card_univ, Fintype.card_fin, abs_div,
    abs_of_pos (by positivity : 0 < (r : ℝ)), div_le_iff₀ (by positivity), mul_comm t]
  exact (hu ⟨a, by simpa using ha⟩).le

end Table

end TopologyByExample.Forcing.CaptureSmall

/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Order.Floor
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Slowly varying interpolation along sparse times

Fix times `0 = T 0 < T 1 < ⋯` whose gaps grow. Linear interpolation of values prescribed at
these times gives a sequence whose consecutive differences tend to zero. Interpolating the
identity gives a slowly growing sequence that passes level `k` only after time `T k`.

This file was written by Claude Opus (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Filter Topology

namespace TopologyByExample.ConnectedEfimov

noncomputable section

/-- A sequence of sparse times starting at zero with gaps tending to infinity. -/
public structure Times where
  /-- The times. -/
  T : ℕ → ℕ
  zero : T 0 = 0
  gap : ∀ k, T k + k + 1 ≤ T (k + 1)

namespace Times

variable (T : Times)

public theorem le_T (k : ℕ) : k ≤ T.T k := by
  induction k with
  | zero => simp
  | succ k ih => have := T.gap k; omega

public theorem strictMono : StrictMono T.T :=
  strictMono_nat_of_lt_succ fun k ↦ by have := T.gap k; omega

/-- The index of the current interval. -/
@[expose] public def phase (n : ℕ) : ℕ := Nat.findGreatest (fun k ↦ T.T k ≤ n) n

public theorem T_phase_le (n : ℕ) : T.T (T.phase n) ≤ n :=
  Nat.findGreatest_spec (P := fun k ↦ T.T k ≤ n) (Nat.zero_le n)
    (by rw [T.zero]; exact Nat.zero_le n)

public theorem lt_T_phase_succ (n : ℕ) : n < T.T (T.phase n + 1) := by
  by_contra h
  push Not at h
  have hle : T.phase n + 1 ≤ n := (T.le_T _).trans h
  exact Nat.findGreatest_is_greatest (P := fun k ↦ T.T k ≤ n) (Nat.lt_succ_self _) hle h

public theorem phase_eq {n k : ℕ} (h1 : T.T k ≤ n) (h2 : n < T.T (k + 1)) : T.phase n = k := by
  have a := T.T_phase_le n
  have b := T.lt_T_phase_succ n
  rcases lt_trichotomy (T.phase n) k with h | h | h
  · have := T.strictMono.monotone (show T.phase n + 1 ≤ k by omega)
    omega
  · exact h
  · have := T.strictMono.monotone (show k + 1 ≤ T.phase n by omega)
    omega

public theorem phase_T (k : ℕ) : T.phase (T.T k) = k :=
  T.phase_eq le_rfl (T.strictMono (Nat.lt_succ_self k))

public theorem le_phase {n k : ℕ} (h : T.T k ≤ n) : k ≤ T.phase n := by
  by_contra hk
  push Not at hk
  have := T.strictMono.monotone (show T.phase n + 1 ≤ k by omega)
  have := T.lt_T_phase_succ n
  omega

public theorem tendsto_phase : Tendsto T.phase atTop atTop :=
  tendsto_atTop_atTop.mpr fun k ↦ ⟨T.T k, fun _ h ↦ T.le_phase h⟩

/-- The length of the current interval. -/
@[expose] public def len (k : ℕ) : ℝ := (T.T (k + 1) : ℝ) - T.T k

public theorem len_ge (k : ℕ) : (k : ℝ) + 1 ≤ T.len k := by
  have := T.gap k
  unfold len
  have : ((T.T k + k + 1 : ℕ) : ℝ) ≤ T.T (k + 1) := by exact_mod_cast this
  push_cast at this
  linarith

public theorem len_pos (k : ℕ) : 0 < T.len k := by
  have := T.len_ge k
  have : (0 : ℝ) ≤ k := k.cast_nonneg
  linarith

/-- The position inside the current interval, in `[0, 1)`. -/
@[expose] public def frac (n : ℕ) : ℝ := ((n : ℝ) - T.T (T.phase n)) / T.len (T.phase n)

public theorem frac_nonneg (n : ℕ) : 0 ≤ T.frac n := by
  have := T.T_phase_le n
  have h : (T.T (T.phase n) : ℝ) ≤ n := by exact_mod_cast this
  exact div_nonneg (by linarith) (T.len_pos _).le

public theorem frac_lt_one (n : ℕ) : T.frac n < 1 := by
  have := T.lt_T_phase_succ n
  have h : (n : ℝ) < T.T (T.phase n + 1) := by exact_mod_cast this
  rw [frac, div_lt_one (T.len_pos _), len]
  linarith

public theorem frac_T (k : ℕ) : T.frac (T.T k) = 0 := by
  simp [frac, T.phase_T]

/-- Successive phases differ by at most one, with a jump exactly at a time `T (k + 1)`. -/
public theorem phase_succ (n : ℕ) :
    T.phase (n + 1) = T.phase n ∨
      (T.phase (n + 1) = T.phase n + 1 ∧ n + 1 = T.T (T.phase n + 1)) := by
  have a := T.T_phase_le n
  have b := T.lt_T_phase_succ n
  by_cases h : n + 1 < T.T (T.phase n + 1)
  · exact Or.inl (T.phase_eq (by omega) h)
  · have he : n + 1 = T.T (T.phase n + 1) := by omega
    refine Or.inr ⟨?_, he⟩
    rw [he, T.phase_T]

/-- Linear interpolation of `v` between the times. -/
@[expose] public def interp (v : ℕ → ℝ) (n : ℕ) : ℝ :=
  v (T.phase n) + (v (T.phase n + 1) - v (T.phase n)) * T.frac n

public theorem interp_T (v : ℕ → ℝ) (k : ℕ) : T.interp v (T.T k) = v k := by
  simp [interp, T.phase_T, T.frac_T]

/-- The increment of an interpolation is the slope of the current interval. -/
public theorem interp_succ (v : ℕ → ℝ) (n : ℕ) :
    T.interp v (n + 1) - T.interp v n =
      (v (T.phase n + 1) - v (T.phase n)) / T.len (T.phase n) := by
  rcases T.phase_succ n with h | ⟨h, he⟩
  · simp only [interp, frac, h]
    push_cast
    ring
  · have hf : T.frac (n + 1) = 0 := by rw [he, T.frac_T]
    have hn : (T.T (T.phase n + 1) : ℝ) = n + 1 := by exact_mod_cast he.symm
    have hl := (T.len_pos (T.phase n)).ne'
    have hfn : T.frac n = 1 - 1 / T.len (T.phase n) := by
      rw [frac]
      field_simp
      rw [len, hn]
      ring
    rw [interp, interp, h, hf, hfn]
    ring

public theorem abs_interp_succ_le (v : ℕ → ℝ) (hv : ∀ k, v k ∈ Set.Icc (0 : ℝ) 1) (n : ℕ) :
    |T.interp v (n + 1) - T.interp v n| ≤ 1 / ((T.phase n : ℝ) + 1) := by
  rw [T.interp_succ, abs_div, abs_of_pos (T.len_pos _)]
  have h1 : |v (T.phase n + 1) - v (T.phase n)| ≤ 1 := by
    obtain ⟨a0, a1⟩ := hv (T.phase n + 1)
    obtain ⟨b0, b1⟩ := hv (T.phase n)
    rw [abs_le]; constructor <;> linarith
  have hp : (0 : ℝ) < (T.phase n : ℝ) + 1 := by positivity
  rw [div_le_div_iff₀ (T.len_pos _) hp]
  nlinarith [T.len_ge (T.phase n), abs_nonneg (v (T.phase n + 1) - v (T.phase n))]

public theorem interp_mem (v : ℕ → ℝ) (hv : ∀ k, v k ∈ Set.Icc (0 : ℝ) 1) (n : ℕ) :
    T.interp v n ∈ Set.Icc (0 : ℝ) 1 := by
  have h0 := T.frac_nonneg n
  have h1 := T.frac_lt_one n
  obtain ⟨a0, a1⟩ := hv (T.phase n)
  obtain ⟨b0, b1⟩ := hv (T.phase n + 1)
  simp only [interp]
  constructor <;> nlinarith

public theorem tendsto_interp_succ_sub (v : ℕ → ℝ) (hv : ∀ k, v k ∈ Set.Icc (0 : ℝ) 1) :
    Tendsto (fun n ↦ T.interp v (n + 1) - T.interp v n) atTop (𝓝 0) := by
  have hb : Tendsto (fun n ↦ 1 / ((T.phase n : ℝ) + 1)) atTop (𝓝 0) :=
    (tendsto_one_div_add_atTop_nhds_zero_nat).comp T.tendsto_phase
  exact (tendsto_zero_iff_abs_tendsto_zero _).mpr
    (squeeze_zero (fun n ↦ abs_nonneg _) (fun n ↦ T.abs_interp_succ_le v hv n) hb)

/-- The slowly growing interpolation of the identity. -/
@[expose] public def level (n : ℕ) : ℝ := T.interp (fun k ↦ k) n

public theorem level_eq (n : ℕ) : T.level n = T.phase n + T.frac n := by
  simp [level, interp]

public theorem phase_le_level (n : ℕ) : (T.phase n : ℝ) ≤ T.level n := by
  rw [level_eq]; linarith [T.frac_nonneg n]

public theorem level_lt (n : ℕ) : T.level n < T.phase n + 1 := by
  rw [level_eq]; linarith [T.frac_lt_one n]

public theorem level_succ_sub (n : ℕ) :
    T.level (n + 1) - T.level n = 1 / T.len (T.phase n) := by
  rw [level, level, interp_succ]
  push_cast
  ring

public theorem level_succ_le (n : ℕ) : T.level (n + 1) ≤ T.level n + 1 / ((T.phase n : ℝ) + 1) := by
  have h := T.level_succ_sub n
  have hp : (0 : ℝ) < (T.phase n : ℝ) + 1 := by positivity
  have : 1 / T.len (T.phase n) ≤ 1 / ((T.phase n : ℝ) + 1) :=
    one_div_le_one_div_of_le hp (T.len_ge _)
  linarith

public theorem level_mono (n : ℕ) : T.level n ≤ T.level (n + 1) := by
  have h := T.level_succ_sub n
  have : 0 < 1 / T.len (T.phase n) := one_div_pos.mpr (T.len_pos _)
  linarith

public theorem tendsto_level : Tendsto T.level atTop atTop :=
  tendsto_atTop_mono (fun n ↦ T.phase_le_level n)
    (tendsto_natCast_atTop_atTop.comp T.tendsto_phase)

public theorem tendsto_level_succ_sub :
    Tendsto (fun n ↦ T.level (n + 1) - T.level n) atTop (𝓝 0) := by
  have hb : Tendsto (fun n ↦ 1 / ((T.phase n : ℝ) + 1)) atTop (𝓝 0) :=
    (tendsto_one_div_add_atTop_nhds_zero_nat).comp T.tendsto_phase
  refine squeeze_zero (fun n ↦ by linarith [T.level_mono n]) (fun n ↦ ?_) hb
  linarith [T.level_succ_le n]

/-- Times dominating a given sequence of thresholds. -/
@[expose] public def ofBound (N : ℕ → ℕ) : Times where
  T := fun k ↦ Nat.rec 0 (fun j t ↦ max (t + j + 1) (N (j + 1))) k
  zero := rfl
  gap := fun _ ↦ le_max_left _ _

public theorem ofBound_ge (N : ℕ → ℕ) {k : ℕ} (hk : 0 < k) : N k ≤ (ofBound N).T k := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
  exact le_max_right _ _

end Times

end

end TopologyByExample.ConnectedEfimov

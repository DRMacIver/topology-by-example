/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Polygon
public import TopologyByExample.Theorems.Accessible.Clock
import Mathlib.Tactic.Linarith

/-!
# Reparametrizing the two sides

Interpolate the first arrival times and continue at unit speed.
At positions within four steps of a vertex, the horizontal matching
still uses only readings within five steps of that vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Accessible

/-- Interpolate the times, adding unit slope beyond the matching. -/
def elapsed (p : ℕ → ℕ) (m : ℕ) (x : ℝ) :=
  x + polygon m (fun i ↦ (time p m i : ℝ) - i) x

variable {p : ℕ → ℕ} {m n i : ℕ} {x : ℝ}

theorem elapsed_continuous (p : ℕ → ℕ) (m : ℕ) : Continuous (elapsed p m) :=
  continuous_id.add (polygon_continuous _ _)

theorem elapsed_at (p : ℕ → ℕ) (hi : i ≤ m) : elapsed p m i = time p m i := by
  rw [elapsed, polygon_at _ hi]
  simp

theorem Clock.elapsed_zero (hp : Clock p m) : elapsed p m 0 = 0 := by
  simpa [hp.time_zero] using elapsed_at p (Nat.zero_le m)

theorem Clock.elapsed_strict (hp : Clock p m) : StrictMono (elapsed p m) := by
  have h : Monotone (fun i ↦ (time p m i : ℝ) - i) := by
    apply monotone_nat_of_le_succ
    intro i
    have hh : (time p m i : ℝ) + 1 ≤ time p m (i + 1) := by
      exact_mod_cast hp.time_mono i.lt_succ_self
    rw [Nat.cast_succ]
    linarith
  exact fun _ _ hxy ↦ add_lt_add_of_lt_of_le hxy (polygon_mono m h hxy.le)

theorem Clock.elapsed_nonneg (hp : Clock p m) (hx : 0 ≤ x) : 0 ≤ elapsed p m x :=
  hp.elapsed_zero ▸ hp.elapsed_strict.monotone hx

private theorem nearby (hp : Clock p m) (hi : i + 5 ≤ m)
    (hx : 0 ≤ x) (hl : (i : ℝ) ≤ x + 4) (hr : x ≤ (i : ℝ) + 4) :
    let k := ⌊elapsed p m x⌋₊
    k < time p m m ∧ i ≤ p k + 4 ∧ p (k + 1) ≤ i + 5 := by
  let k := ⌊elapsed p m x⌋₊
  have h₁ : ((i - 4 : ℕ) : ℝ) ≤ x := by
    rcases le_total 4 i with hh | hh
    · rw [Nat.cast_sub hh]
      norm_num
      linarith
    simpa [Nat.sub_eq_zero_of_le hh] using hx
  have h₂ : x < ↑(i + 5 : ℕ) := by push_cast; linarith
  have hu := hp.elapsed_strict.monotone h₁
  have hv := hp.elapsed_strict h₂
  rw [elapsed_at p (by omega : i - 4 ≤ m)] at hu
  rw [elapsed_at p hi] at hv
  have hkt : k < time p m (i + 5) :=
    by exact_mod_cast (Nat.floor_le (hp.elapsed_nonneg hx)).trans_lt hv
  have htk : time p m (i - 4) ≤ k := Nat.le_floor hu
  have hkl := (hp.reached (i := i - 4) (by omega) k).mp htk
  have hkr := hp.mono hkt
  rw [hp.at_time hi] at hkr
  exact ⟨hkt.trans_le (hp.time_mono.monotone hi), (show i ≤ p k + 4 by omega), hkr⟩

private theorem short_steps {A : ℕ → ℝ} {δ : ℝ} (hs : ∀ i, |A (i + 1) - A i| ≤ 2 * δ)
    {i j : ℕ} (hi : i ≤ j) :
    |A j - A i| ≤ ((j : ℝ) - i) * (2 * δ) := by
  induction j, hi using Nat.le_induction with
  | base => simp
  | succ j _ ih =>
    rw [Nat.cast_succ]
    linarith [abs_sub_le (A (j + 1)) (A j) (A i), hs j]

private theorem five_steps {A : ℕ → ℝ} {δ : ℝ} (hδ : 0 < δ)
    (hs : ∀ i, |A (i + 1) - A i| ≤ 2 * δ) {i j : ℕ}
    (hi : i ≤ j + 4) (hj : j ≤ i + 5) : |A j - A i| ≤ 10 * δ := by
  rcases le_total i j with he | he
  · have hh : (j : ℝ) ≤ i + 5 := by exact_mod_cast hj
    nlinarith [short_steps hs he]
  have hh : (i : ℝ) ≤ j + 4 := by exact_mod_cast hi
  rw [abs_sub_comm]
  nlinarith [short_steps hs he]

/-- A matching coordinate stays close on an entire four-step interval. -/
theorem Clock.track (hp : Clock p (m + 1)) (hn : time p (m + 1) (m + 1) ≤ n)
    {f A : ℕ → ℝ} (hf : ∀ k, p k ≤ m → f k = A (p k)) {δ : ℝ} (hδ : 0 < δ)
    (hs : ∀ i, |A (i + 1) - A i| ≤ 2 * δ)
    (hi : i + 5 ≤ m) (hx : 0 ≤ x) (hl : (i : ℝ) ≤ x + 4) (hr : x ≤ (i : ℝ) + 4) :
    |polygon n f (elapsed p (m + 1) x) - A i| ≤ 10 * δ := by
  let k := ⌊elapsed p (m + 1) x⌋₊
  obtain ⟨hk, hk₁, hk₂⟩ := nearby hp (by omega : i + 5 ≤ m + 1) hx hl hr
  have hb := polygon_between (f := f) (hk.trans_le hn) (Nat.floor_le (hp.elapsed_nonneg hx))
    (Nat.lt_floor_add_one _).le
  have hu : ∀ j, k ≤ j → j ≤ k + 1 → |f j - A i| ≤ 10 * δ := by
    intro j hj hj'
    have hv := hp.mono hj
    have hw := hp.mono hj'
    change i ≤ p k + 4 at hk₁
    change p (k + 1) ≤ i + 5 at hk₂
    rw [hf _ (by omega)]
    exact five_steps hδ hs (by omega) (by omega)
  have h₁ := abs_le.mp (hu k le_rfl k.le_succ)
  have h₂ := abs_le.mp (hu (k + 1) k.le_succ le_rfl)
  have h₃ : A i - 10 * δ ≤ min (f k) (f (k + 1)) := le_min (by linarith) (by linarith)
  have h₄ : max (f k) (f (k + 1)) ≤ A i + 10 * δ := max_le (by linarith) (by linarith)
  rw [abs_le]
  constructor <;> linarith [h₃.trans hb.1, hb.2.trans h₄]

end TopologyByExample.Accessible

/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Ray

/-!
# Coordinates along the family of selected intervals

In one block t is the displacement of the interval centre, u the
fraction of missing length assigned to the next tip, and ρ one eighth
of the cone radius. The three linear pieces join end to end. The
weighted average of u and t determines a point of this path uniquely
for every positive block weight r. At the limiting triod only u matters.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped unitInterval

/-- The three pieces of the path across one block. -/
def PathData (ρ t u : ℝ) : Prop :=
  (u = 0 ∧ 2 * t ≤ 1 - ρ) ∨ 2 * t = 1 - ρ + 2 * ρ * u ∨
    (u = 1 ∧ 1 + ρ ≤ 2 * t)

/-- Left endpoint relative to the block index. -/
def left (ρ t u : ℝ) := ρ + min (2 * t) (1 - ρ) + ρ * u

/-- Right endpoint relative to the block index. -/
def right (ρ t u : ℝ) := 3 - ρ + max 0 (2 * t - 1 - ρ) + ρ * u

/-- The parameter is strictly increasing even on pieces with constant u. -/
def avg (r t u : unitInterval) : unitInterval :=
  ⟨((u : ℝ) + r * (t : ℝ)) / (1 + r), by
    have hr := r.property.1
    have ht := t.property.1
    have hu := u.property.1
    refine ⟨by positivity, (div_le_one (by positivity)).mpr ?_⟩
    nlinarith [t.property.2, u.property.2]⟩

theorem avg_eq (r t u v : unitInterval) :
    avg r t u = v ↔ (u : ℝ) + r * (t : ℝ) = v * (1 + (r : ℝ)) :=
  Subtype.ext_iff.trans (div_eq_iff (by linarith [r.property.1] : (1 : ℝ) + r ≠ 0))

theorem avg_zero (r t u : unitInterval) (hr : 0 < (r : ℝ)) (he : avg r t u = 0) :
    t = 0 ∧ u = 0 := by
  have h := (avg_eq ..).mp he
  change (u : ℝ) + r * (t : ℝ) = 0 * _ at h
  have ht := t.property.1
  have hu := u.property.1
  constructor <;> apply Subtype.ext
  · change (t : ℝ) = 0
    nlinarith
  · change (u : ℝ) = 0
    nlinarith

theorem avg_one (r t u : unitInterval) (hr : 0 < (r : ℝ)) (he : avg r t u = 1) :
    t = 1 ∧ u = 1 := by
  have h := (avg_eq ..).mp he
  change (u : ℝ) + r * (t : ℝ) = 1 * _ at h
  have ht := t.property.2
  have hu := u.property.2
  constructor <;> apply Subtype.ext
  · change (t : ℝ) = 1
    nlinarith
  · change (u : ℝ) = 1
    nlinarith

theorem path_unique {ρ : ℝ} (hp : 0 ≤ ρ) {r t u t' u' : unitInterval}
    (hr : 0 < (r : ℝ)) (h : PathData ρ t u) (h' : PathData ρ t' u')
    (he : avg r t u = avg r t' u') : t = t' ∧ u = u' := by
  have E : (u : ℝ) + r * (t : ℝ) = (u' : ℝ) + r * (t' : ℝ) :=
    ((avg_eq ..).mp he).trans ((avg_eq ..).mp rfl).symm
  have mono {s v s' v' : unitInterval} (h : PathData ρ s v) (h' : PathData ρ s' v')
      (hv : (v : ℝ) < v') : (s : ℝ) ≤ s' := by
    have hu := v.property.1
    have hv' := v'.property.2
    rcases h with ⟨h, he⟩ | h | ⟨h, he⟩ <;>
      rcases h' with ⟨h', he'⟩ | h' | ⟨h', he'⟩ <;> nlinarith
  have hu : (u : ℝ) = u' := by
    rcases lt_trichotomy (u : ℝ) u' with hl | he | hg
    · nlinarith [mono h h' hl]
    · exact he
    · nlinarith [mono h' h hg]
  rw [hu] at E
  exact ⟨Subtype.ext (mul_left_cancel₀ hr.ne' (add_left_cancel E)), Subtype.ext hu⟩

theorem path_exists {ρ : ℝ} (hp : 0 ≤ ρ) (hp' : ρ ≤ 1)
    (r v : unitInterval) : ∃ t u : unitInterval, PathData ρ t u ∧ avg r t u = v := by
  have hr := r.property.1
  let y := (v : ℝ) * (1 + r)
  have hy : 0 ≤ y := mul_nonneg v.property.1 (by linarith)
  have hy' : y ≤ 1 + r := mul_le_of_le_one_left (by linarith) v.property.2
  by_cases h : 2 * y < (r : ℝ) * (1 - ρ)
  · have hr' : 0 < (r : ℝ) := by nlinarith
    have he : 2 * (y / r) ≤ 1 - ρ := by rw [← mul_div_assoc, div_le_iff₀ hr']; nlinarith
    refine ⟨⟨y / r, div_nonneg hy hr, by linarith⟩, 0, Or.inl ⟨rfl, he⟩,
      (avg_eq ..).mpr ?_⟩
    change 0 + r * (y / r) = y
    rw [zero_add, mul_div_cancel₀ _ hr'.ne']
  by_cases h' : 2 + (r : ℝ) * (1 + ρ) < 2 * y
  · have hr' : 0 < (r : ℝ) := by nlinarith
    have he : 1 + ρ ≤ 2 * ((y - 1) / r) := by
      rw [← mul_div_assoc, le_div_iff₀ hr']
      nlinarith
    refine ⟨⟨(y - 1) / r, by linarith, (div_le_one hr').mpr (by linarith)⟩, 1,
      Or.inr (Or.inr ⟨rfl, he⟩), (avg_eq ..).mpr ?_⟩
    change 1 + r * ((y - 1) / r) = y
    rw [mul_div_cancel₀ _ hr'.ne']
    ring
  have hd : 0 < 2 + 2 * (r : ℝ) * ρ := by positivity
  let u := (2 * y - (r : ℝ) * (1 - ρ)) / (2 + 2 * (r : ℝ) * ρ)
  have hu : 0 ≤ u := div_nonneg (by linarith) hd.le
  have hu' : u ≤ 1 := (div_le_one hd).mpr (by linarith)
  let t := (1 - ρ + 2 * ρ * u) / 2
  have ht : 2 * t = 1 - ρ + 2 * ρ * u := by unfold t; ring
  refine ⟨⟨t, by nlinarith, by nlinarith⟩, ⟨u, hu, hu'⟩, Or.inr (Or.inl ht),
    (avg_eq ..).mpr ?_⟩
  change u + r * t = y
  have he : u * (2 + 2 * (r : ℝ) * ρ) = 2 * y - r * (1 - ρ) := div_mul_cancel₀ _ hd.ne'
  linear_combination he / 2 + (r : ℝ) * ht / 2

theorem path_bounds {ρ t u : ℝ} (hp : 0 ≤ ρ) (hp' : ρ ≤ 1 / 8)
    (ht : t ∈ unitInterval) (hu : u ∈ unitInterval) (h : PathData ρ t u) :
    let a := left ρ t u
    let b := right ρ t u
    a + b = 3 + 2 * t ∧ 0 ≤ a ∧ a ≤ 1 + ρ ∧ 3 - ρ ≤ b ∧ b ≤ 4 ∧
    a ≥ ρ * (1 - u) ∧ b ≤ 4 - ρ * u ∧
    max 0 (3 - b) = ρ * (1 - u) ∧ max 0 (a - 1) = ρ * u := by
  have hn := mul_nonneg hp hu.1
  have hm := mul_le_of_le_one_right hp hu.2
  dsimp only [left, right]
  rcases h with ⟨rfl, he⟩ | he | ⟨rfl, he⟩
  · rw [min_eq_left he, max_eq_left (by linarith)]
    have := ht.1
    rw [max_eq_right (by linarith), max_eq_left (by linarith)]
    exact ⟨by linarith, by linarith, by linarith, by linarith, by linarith,
      by linarith, by linarith, by linarith, by linarith⟩
  · rw [min_eq_right (by linarith), max_eq_left (by linarith)]
    rw [max_eq_right (by linarith), max_eq_right (by linarith)]
    repeat' first | constructor | linarith
  · rw [min_eq_right (by linarith), max_eq_right (by linarith)]
    have := ht.2
    rw [max_eq_left (by linarith), max_eq_right (by linarith)]
    repeat' first | constructor | linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

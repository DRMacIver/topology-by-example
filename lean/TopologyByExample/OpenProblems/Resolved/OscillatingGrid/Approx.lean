/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.OscillatingGrid.Grid

/-!
# Oscillating approximations on the grid

Choose mesh points strictly below and above the prescribed value in alternation. Splicing
such a sequence into another one preserves any finite prefix and changes its limit to the
value prescribed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.OscillatingGrid

open TopologicalSpace

open scoped _root_.OnePoint

/-- Alternate below and above the nearest lower mesh point. -/
def level (t : ℝ) (n : ℕ) : ℤ :=
  if Even n then ⌊t * weight n⌋ - 1 else ⌊t * weight n⌋ + 2

/-- The corresponding real-valued approximation. -/
def approx (t : ℝ) (n : ℕ) := (level t n : ℝ) / weight n

/-- A step is accurate to two units of the mesh, on the prescribed side. -/
theorem approx_bound (t : ℝ) (n : ℕ) :
    t - 2 / weight n ≤ approx t n ∧ approx t n ≤ t + 2 / weight n ∧
      (Even n → approx t n < t) ∧ (¬Even n → t < approx t n) := by
  have h := weight_pos n
  have h₁ := Int.floor_le (t * weight n)
  have h₂ := Int.lt_floor_add_one (t * weight n)
  unfold approx
  rw [le_div_iff₀ h, div_le_iff₀ h, sub_mul, add_mul, div_mul_cancel₀ _ h.ne',
    div_lt_iff₀ h, lt_div_iff₀ h]
  by_cases he : Even n
  · simp only [level, he, ↓reduceIte, Int.cast_sub, Int.cast_one, not_true_eq_false,
      false_implies, true_implies, and_true]
    constructor
    · linarith
    · constructor <;> linarith
  · simp only [level, he, ↓reduceIte, Int.cast_add, Int.cast_ofNat, not_false_eq_true,
      false_implies, true_implies, true_and]
    constructor
    · linarith
    · constructor <;> linarith

/-- Convergence to the specified value. -/
theorem approx_tendsto (t : ℝ) : Tendsto (approx t) atTop (𝓝 t) := by
  have h : Tendsto (fun n => 2 / weight n) atTop (𝓝 0) := by
    simpa [weight, div_eq_mul_inv] using
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul 2
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le
    (by simpa using (tendsto_const_nhds (x := t)).sub h)
    (by simpa using (tendsto_const_nhds (x := t)).add h)
    (fun n => (approx_bound t n).1) (fun n => (approx_bound t n).2.1)

/-- Any convergent mesh sequence eventually given by these approximations is an
oscillating path. -/
theorem realize (t : ℝ) (u : ℕ → ℝ) (hu : ∀ n, ∃ k : ℤ, weight n * u n = k)
    (he : u =ᶠ[atTop] approx t) : ∃ y : Path, value y = t ∧ ∀ n : ℕ, y.val n = u n := by
  let f := OnePoint.continuousMapMkNat u t ((approx_tendsto t).congr' he.symm)
  have h : Swings f := by
    obtain ⟨m, hm⟩ := eventually_atTop.mp he
    intro N
    let k := max m N
    have hl : u (2 * k) < t :=
      (hm _ (by omega : m ≤ 2 * k)).trans_lt ((approx_bound t _).2.2.1 (even_two_mul _))
    have hr : t < u (2 * k + 1) :=
      ((approx_bound t _).2.2.2
        (Nat.not_even_iff_odd.mpr (odd_two_mul_add_one k))).trans_eq (hm _ (by omega)).symm
    exact ⟨⟨2 * k, by omega, hl⟩, 2 * k + 1, by omega, hr⟩
  exact ⟨⟨f, hu, h⟩, rfl, fun _ => rfl⟩

/-- Each approximation is at a mesh point. -/
theorem approx_mesh (t : ℝ) (n : ℕ) : ∃ k : ℤ, weight n * approx t n = k := by
  refine ⟨level t n, ?_⟩
  rw [approx, mul_comm, div_mul_cancel₀ _ (weight_pos n).ne']

/-- Arbitrary limits are realized. -/
theorem onto (t : ℝ) : ∃ y : Path, value y = t := by
  obtain ⟨y, hy, _⟩ := realize t _ (approx_mesh t) EventuallyEq.rfl
  exact ⟨y, hy⟩

/-- Changing the limit costs at most the distance between the limits plus any given error. -/
theorem move (x : Path) (t δ : ℝ) (hd : 0 < δ) :
    ∃ y : Path, value y = t ∧ dist y x ≤ dist t (value x) + δ := by
  have he : ∀ᶠ n : ℕ in atTop, dist (approx t n) (x.val n) < dist t (value x) + δ :=
    ((approx_tendsto t).dist (converge x)).eventually
      (gt_mem_nhds (lt_add_of_pos_right _ hd))
  obtain ⟨N, hn⟩ := eventually_atTop.mp he
  let u (n : ℕ) := if N ≤ n then approx t n else x.val n
  have hm (n : ℕ) : ∃ k : ℤ, weight n * u n = k := by
    unfold u
    split
    · exact approx_mesh _ _
    · exact x.property.1 _
  obtain ⟨y, hy, hxy⟩ := realize t u hm
    ((eventually_ge_atTop N).mono fun _ h => ite_eq_left h)
  refine ⟨y, hy, (ContinuousMap.dist_le (f := y.val) (g := x.val) (by positivity)).mpr ?_⟩
  intro p
  induction p using OnePoint.rec with
  | infty =>
    change dist (value y) (value x) ≤ _
    rw [hy]
    exact le_add_of_nonneg_right hd.le
  | coe n =>
    rw [hxy]
    unfold u
    split
    · exact (hn _ ‹_›).le
    · rw [dist_self]
      positivity

end TopologyByExample.OpenProblems.Resolved.OscillatingGrid

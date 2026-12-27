/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Analysis.Normed.Field.Lemmas
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic

/-!
# Retractions onto sparse vectors

Let `V` be the space of real vectors with finitely many coordinates, with the maximum norm. A
vector is `d`-sparse if it has at most `d` nonzero coordinates. We move every coordinate of `v`
towards zero by the distance of `v` from the `d`-sparse vectors. This gives a Lipschitz retraction
`shrink d` onto the `d`-sparse vectors, whose Lipschitz constant does not depend on the dimension.

Let `v 0, …, v t` be vectors, and let `d` be a monotone sequence. The differences
`w m = v m - shrink (d (t - m - 1)) (v (m + 1))` for `m < M` are small if `v 0` is close to a
`d (t - M)`-sparse vector and `v 0, …, v M` are close to each other. Conversely, if these
differences are small, then `v 0` is close to a `d (t - M)`-sparse vector and `v 0, …, v (M - 1)`
are close to each other. The estimates depend on `M` only.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Metric

namespace TopologyByExample.OpenProblems.Resolved.SparseShrink

variable {ι : Type}

/-- The vectors with at most `d` nonzero coordinates. -/
@[expose] def Sparse (ι : Type) (d : ℕ) : Set (ι → ℝ) := {v | {i | v i ≠ 0}.encard ≤ d}

theorem zero_mem_sparse (d : ℕ) : (0 : ι → ℝ) ∈ Sparse ι d := by
  have : {i : ι | (0 : ι → ℝ) i ≠ 0} = ∅ := by ext; simp
  change {i : ι | (0 : ι → ℝ) i ≠ 0}.encard ≤ d
  rw [this, encard_empty]
  exact zero_le

theorem sparse_mono {d e : ℕ} (h : d ≤ e) : Sparse ι d ⊆ Sparse ι e := fun _ hv ↦
  le_trans (b := (d : ℕ∞)) hv (by exact_mod_cast h)

variable [Fintype ι]

/-- The distance from the sparse vectors. -/
private noncomputable def radius (d : ℕ) (v : ι → ℝ) : ℝ := infDist v (Sparse ι d)

/-- Truncation at height `r`. -/
private noncomputable def clip (r x : ℝ) : ℝ := max (-r) (min r x)

private theorem abs_clip_sub_le (r r' x x' : ℝ) :
    |clip r x - clip r' x'| ≤ max |r - r'| |x - x'| := by
  refine (abs_max_sub_max_le_max _ _ _ _).trans (max_le ?_ (abs_min_sub_min_le_max _ _ _ _))
  rw [neg_sub_neg, abs_sub_comm]
  exact le_max_left _ _

/-- Moves the coordinates towards zero by the distance from the sparse vectors. -/
noncomputable def shrink (d : ℕ) (v : ι → ℝ) : ι → ℝ := fun i ↦ v i - clip (radius d v) (v i)

theorem shrink_eq_self {d : ℕ} {v : ι → ℝ} (hv : v ∈ Sparse ι d) : shrink d v = v := by
  have h : radius d v = 0 := infDist_zero_of_mem hv
  ext i
  rw [shrink, h, clip, neg_zero, max_eq_left (min_le_left _ _), sub_zero]

/-- A bound for the number of coordinates which exceed the distance from the sparse vectors. -/
theorem encard_lt_abs_le {d : ℕ} {v z : ι → ℝ} (hz : z ∈ Sparse ι d) {ε : ℝ}
    (h : ‖v - z‖ ≤ ε) : {i | ε < |v i|}.encard ≤ d := by
  refine (encard_le_encard (t := {i | z i ≠ 0}) fun i hi hzi ↦ ?_).trans hz
  have h1 := (norm_le_pi_norm (v - z) i).trans h
  rw [Pi.sub_apply, hzi, sub_zero, Real.norm_eq_abs] at h1
  exact h1.not_gt hi

theorem exists_sparse {d : ℕ} {v : ι → ℝ} {ε : ℝ} (hε : 0 ≤ ε)
    (h : {i | ε < |v i|}.encard ≤ d) : ∃ z ∈ Sparse ι d, ‖v - z‖ ≤ ε := by
  classical
  refine ⟨fun i ↦ if ε < |v i| then v i else 0, ?_, ?_⟩
  · refine (encard_le_encard fun i hi ↦ ?_).trans h
    by_contra hc
    exact hi (ite_eq_right hc)
  · refine (pi_norm_le_iff_of_nonneg hε).2 fun i ↦ ?_
    by_cases hi : ε < |v i|
    · rw [Pi.sub_apply, ite_eq_left hi, sub_self, norm_zero]
      exact hε
    · rw [Pi.sub_apply, ite_eq_right hi, sub_zero]
      exact not_lt.1 hi

theorem shrink_mem (d : ℕ) (v : ι → ℝ) : shrink d v ∈ Sparse ι d := by
  have hr : 0 ≤ radius d v := infDist_nonneg
  have hsub : {i | shrink d v i ≠ 0} ⊆ {i | radius d v < |v i|} := fun i hi ↦ by
    by_contra hc
    refine hi ?_
    have hc : ¬ radius d v < |v i| := hc
    have h1 := abs_le.1 (not_lt.1 hc)
    rw [shrink, clip, min_eq_right h1.2, max_eq_right h1.1, sub_self]
  refine (encard_le_encard hsub).trans ?_
  by_contra! hlt
  -- all large coordinates exceed the distance by some fixed amount
  obtain ⟨i₀, hi₀⟩ : {i | radius d v < |v i|}.Nonempty := by
    rw [← encard_pos]
    exact zero_le.trans_lt hlt
  obtain ⟨j, hj, hmin⟩ := (toFinite {i | radius d v < |v i|}).exists_minimalFor
    (fun i ↦ |v i|) _ ⟨i₀, hi₀⟩
  have hle : ∀ i, radius d v < |v i| → |v j| ≤ |v i| := fun i hi ↦
    (le_total |v j| |v i|).elim id fun h ↦ hmin hi h
  have hj : radius d v < |v j| := hj
  refine hj.not_ge ?_
  refine (le_infDist ⟨0, zero_mem_sparse d⟩).2 fun z hz ↦ ?_
  by_contra! hdist
  rw [dist_eq_norm] at hdist
  obtain ⟨s, hs1, hs2⟩ := exists_between hdist
  refine hlt.not_ge ((encard_le_encard fun i hi ↦ ?_).trans (encard_lt_abs_le hz hs1.le))
  exact hs2.trans_le (hle i hi)

theorem norm_shrink_sub_le (d : ℕ) (v v' : ι → ℝ) :
    ‖shrink d v - shrink d v'‖ ≤ 3 * ‖v - v'‖ := by
  refine (pi_norm_le_iff_of_nonneg (by positivity)).2 fun i ↦ ?_
  have h1 : |v i - v' i| ≤ ‖v - v'‖ := norm_le_pi_norm (v - v') i
  have h2 : |radius d v - radius d v'| ≤ ‖v - v'‖ := by
    rw [← dist_eq_norm]
    exact (lipschitz_infDist_pt (Sparse ι d)).dist_le_mul v v' |>.trans_eq (by simp)
  have h3 := abs_clip_sub_le (radius d v) (radius d v') (v i) (v' i)
  have h4 : |clip (radius d v) (v i) - clip (radius d v') (v' i)| ≤ ‖v - v'‖ :=
    h3.trans (max_le h2 h1)
  rw [Pi.sub_apply, Real.norm_eq_abs, shrink, shrink]
  rw [abs_le] at *
  constructor <;> linarith [h1.1, h1.2, h4.1, h4.2, norm_nonneg (v - v')]

theorem uniformContinuous_shrink (d : ℕ) : UniformContinuous (shrink (ι := ι) d) :=
  (LipschitzWith.of_dist_le' (K := 3) fun v v' ↦ by
    simpa only [dist_eq_norm] using norm_shrink_sub_le d v v').uniformContinuous

variable {d : ℕ → ℕ} {t : ℕ} {v : ℕ → ι → ℝ}

/-- Differences are small if the vectors are close to each other and to a sparse vector. -/
theorem norm_sub_shrink_le (hd : Monotone d) {M : ℕ} (hM : M ≤ t) {ε : ℝ} {z : ι → ℝ}
    (hz : z ∈ Sparse ι (d (t - M))) (h0 : ‖v 0 - z‖ ≤ ε) (h : ∀ m < M, ‖v (m + 1) - v m‖ ≤ ε)
    {m : ℕ} (hm : m < M) :
    ‖v m - shrink (d (t - m - 1)) (v (m + 1))‖ ≤ 4 * (M + 1) * ε := by
  have hε : 0 ≤ ε := (norm_nonneg _).trans h0
  have key : ∀ k ≤ M, ‖v k - z‖ ≤ (k + 1) * ε := by
    intro k
    induction k with
    | zero => intro _; simpa using h0
    | succ k ih =>
      intro hk
      have h1 := norm_sub_le_norm_sub_add_norm_sub (v (k + 1)) (v k) z
      push_cast
      linarith [ih (by omega), h k (by omega)]
  have hz' : z ∈ Sparse ι (d (t - m - 1)) := sparse_mono (hd (by omega)) hz
  have h1 := norm_shrink_sub_le (d (t - m - 1)) (v (m + 1)) z
  rw [shrink_eq_self hz'] at h1
  have h2 := norm_sub_le_norm_sub_add_norm_sub (v m) z (shrink (d (t - m - 1)) (v (m + 1)))
  rw [norm_sub_rev z] at h2
  have h3 := key m hm.le
  have h4 := key (m + 1) hm
  have h5 : (m : ℝ) + 1 ≤ M := by exact_mod_cast hm
  push_cast at h4
  nlinarith

/-- If the differences are small, then the vectors are close to each other and to a sparse
vector. -/
theorem exists_sparse_near (hd : Monotone d) {M : ℕ} (hM : M ≤ t) {ε : ℝ}
    (h : ∀ m < M, ‖v m - shrink (d (t - m - 1)) (v (m + 1))‖ ≤ ε) :
    ∃ z ∈ Sparse ι (d (t - M)), ∀ m < M, ‖v m - z‖ ≤ 4 ^ M * ε := by
  refine ⟨shrink (d (t - M)) (v M), shrink_mem _ _, fun m hm ↦ ?_⟩
  set z := shrink (d (t - M)) (v M)
  have hε : 0 ≤ ε := (norm_nonneg _).trans (h m hm)
  have key : ∀ k < M, ‖v (M - 1 - k) - z‖ ≤ 4 ^ k * ε := by
    intro k
    induction k with
    | zero =>
      intro hk
      have h1 := h (M - 1) (by omega)
      rw [show M - 1 + 1 = M by omega, show t - (M - 1) - 1 = t - M by omega] at h1
      simpa using h1
    | succ k ih =>
      intro hk
      have h1 := h (M - 1 - (k + 1)) (by omega)
      rw [show M - 1 - (k + 1) + 1 = M - 1 - k by omega] at h1
      have hz : z ∈ Sparse ι (d (t - (M - 1 - (k + 1)) - 1)) :=
        sparse_mono (hd (by omega)) (shrink_mem _ _)
      have h2 := norm_shrink_sub_le (d (t - (M - 1 - (k + 1)) - 1)) (v (M - 1 - k)) z
      rw [shrink_eq_self hz] at h2
      have h3 := norm_sub_le_norm_sub_add_norm_sub (v (M - 1 - (k + 1)))
        (shrink (d (t - (M - 1 - (k + 1)) - 1)) (v (M - 1 - k))) z
      have h4 : (1 : ℝ) ≤ 4 ^ k := one_le_pow₀ (by norm_num)
      rw [pow_succ]
      nlinarith [ih (by omega)]
  have h1 := key (M - 1 - m) (by omega)
  rw [show M - 1 - (M - 1 - m) = m by omega] at h1
  exact h1.trans (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num) (by omega)) hε)

end TopologyByExample.OpenProblems.Resolved.SparseShrink

end

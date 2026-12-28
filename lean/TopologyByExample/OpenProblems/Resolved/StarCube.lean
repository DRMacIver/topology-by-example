/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Normed.Group.Constructions
import TopologyByExample.OpenProblems.Resolved.SupportedMoves
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Module

/-!
# A map of the cube to a star and its shifts

Let `L` be a finite set with a marked element `r`. We define a map of the cube over `L` to the star
with a leg for each element of `L`. The map is given by its heights in the legs, at most one of
which is different from `0`. The leg of `r` is the image of the upper half `x r > 1/2`, and the leg
of `j ≠ r` is the image of a small ball around the point `peak j` of the boundary.

A shift is a homeomorphism which is the identity on the boundary, and after which the height in
each leg is still at most the corresponding coordinate. Each shift can be changed by a small amount
so that a given leg is reached near a given point whose value was the centre of the star.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Metric

namespace TopologyByExample.StarCube

variable {L : Type*} [Fintype L] [DecidableEq L]

/-- The point of the cube with the largest height in the leg of `j`. -/
@[expose] noncomputable def peak (j : L) : L → ℝ := Pi.single j (1 / 2)

/-- The heights in the legs of the star. -/
@[expose] noncomputable def base (r : L) (x : L → ℝ) (i : L) : ℝ :=
  if i = r then max (2 * x r - 1) 0 else max (1 / 8 - ‖x - peak i‖) 0

/-- The cube. -/
@[expose] def cube (L : Type*) : Set (L → ℝ) := {x | ∀ i, x i ∈ Icc (0 : ℝ) 1}

/-- The interior of the cube. -/
@[expose] def inner (L : Type*) : Set (L → ℝ) := {x | ∀ i, x i ∈ Ioo (0 : ℝ) 1}

/-- A homeomorphism which is the identity outside the interior of the cube, after which the heights
in the legs are still bounded by the coordinates. -/
structure IsShift (r : L) (ψ : (L → ℝ) ≃ₜ (L → ℝ)) : Prop where
  /-- The map is the identity outside the interior of the cube. -/
  out : ∀ y ∉ inner L, ψ y = y
  /-- The height in a leg is at most the corresponding coordinate. -/
  low : ∀ x ∈ cube L, ∀ i, base r (ψ x) i ≤ x i

variable {r : L}

omit [Fintype L] [DecidableEq L] in
theorem inner_subset : inner L ⊆ cube L := fun _ hx i ↦ Ioo_subset_Icc_self (hx i)

omit [Fintype L] [DecidableEq L] in
theorem isOpen_inner [Finite L] : IsOpen (inner L) := by
  simp only [inner, ofPred_forall]
  exact isOpen_iInter_of_finite fun i ↦ isOpen_Ioo.preimage (continuous_apply i)

omit [Fintype L] [DecidableEq L] in
theorem isCompact_cube : IsCompact (cube L) := by
  have h1 : cube L = univ.pi fun _ ↦ Icc (0 : ℝ) 1 := by ext; simp only [cube, mem_univ_pi]; rfl
  rw [h1]
  exact isCompact_univ_pi fun _ ↦ isCompact_Icc

omit [Fintype L] in
theorem peak_self (j : L) : peak j j = 1 / 2 := Pi.single_eq_same _ _

omit [Fintype L] in
theorem peak_ne {j k : L} (h : k ≠ j) : peak j k = 0 := Pi.single_eq_of_ne h _

omit [Fintype L] in
theorem peak_mem (j : L) : peak j ∈ cube L := fun i ↦ by
  rcases eq_or_ne i j with rfl | h
  · rw [peak_self]; norm_num
  · rw [peak_ne h]; norm_num

omit [Fintype L] in
theorem peak_notMem {j : L} (h : j ≠ r) : peak j ∉ inner L := fun h1 ↦ by
  have := (h1 r).1
  rw [peak_ne h.symm] at this
  exact lt_irrefl _ this

@[fun_prop]
theorem continuous_base : Continuous (base r) := by
  refine continuous_pi fun i ↦ ?_
  unfold base
  split_ifs <;> fun_prop

theorem base_self (x : L → ℝ) : base r x r = max (2 * x r - 1) 0 := ite_eq_left rfl

theorem base_ne {i : L} (h : i ≠ r) (x : L → ℝ) : base r x i = max (1 / 8 - ‖x - peak i‖) 0 :=
  ite_eq_right h

theorem base_nonneg (x : L → ℝ) (i : L) : 0 ≤ base r x i := by
  unfold base
  split_ifs <;> exact le_max_right _ _

private theorem pos_ne {i : L} (h : i ≠ r) {x : L → ℝ} (hx : 0 < base r x i) (k : L) :
    |x k - peak i k| < 1 / 8 := by
  rw [base_ne h, lt_max_iff, or_iff_left (lt_irrefl _), sub_pos] at hx
  exact (norm_le_pi_norm (x - peak i) k).trans_lt hx

private theorem base_eq_zero {i : L} (h : i ≠ r) {x : L → ℝ} (k : L)
    (hk : 1 / 8 ≤ |x k - peak i k|) : base r x i = 0 := by
  by_contra hne
  exact (pos_ne h ((base_nonneg x i).lt_of_ne' hne) k).not_ge hk

private theorem exists_far {i : L} (h : i ≠ r) {x : L → ℝ} (hx : base r x i = 0) :
    ∃ k, 1 / 8 ≤ |x k - peak i k| := by
  by_contra! hcon
  have h1 : ‖x - peak i‖ < 1 / 8 := (pi_norm_lt_iff (by norm_num)).mpr hcon
  rw [base_ne h] at hx
  linarith [le_max_left (1 / 8 - ‖x - peak i‖) 0]

theorem base_mul (x : L → ℝ) {i j : L} (hij : i ≠ j) (hi : 0 < base r x i) : base r x j = 0 := by
  by_cases hir : i = r
  · subst hir
    rw [base_self, lt_max_iff, or_iff_left (lt_irrefl _)] at hi
    refine base_eq_zero hij.symm i ?_
    rw [peak_ne hij, sub_zero]
    exact (by linarith : (1 : ℝ) / 8 ≤ x i).trans (le_abs_self _)
  · have h1 := pos_ne hir hi
    by_cases hjr : j = r
    · subst hjr
      have h2 := h1 j
      rw [peak_ne (Ne.symm hir), sub_zero, abs_lt] at h2
      rw [base_self, max_eq_right (by linarith)]
    · refine base_eq_zero hjr i ?_
      have h2 := h1 i
      rw [peak_self, abs_lt] at h2
      rw [peak_ne hij, sub_zero]
      exact (by linarith : (1 : ℝ) / 8 ≤ x i).trans (le_abs_self _)

theorem base_le {x : L → ℝ} (hx : x ∈ cube L) (i : L) : base r x i ≤ x i := by
  rcases (base_nonneg (r := r) x i).eq_or_lt with h | h
  · exact h ▸ (hx i).1
  · by_cases hir : i = r
    · subst hir
      rw [base_self]
      exact max_le (by linarith [(hx i).2]) (hx i).1
    · have h1 := pos_ne hir h i
      rw [peak_self, abs_lt] at h1
      rw [base_ne hir]
      exact max_le (by linarith [norm_nonneg (x - peak i)]) (hx i).1

theorem base_le_one {x : L → ℝ} (hx : x ∈ cube L) (i : L) : base r x i ≤ 1 :=
  (base_le hx i).trans (hx i).2

theorem base_le_eighth {i : L} (h : i ≠ r) (x : L → ℝ) : base r x i ≤ 1 / 8 := by
  rw [base_ne h]
  exact max_le (by linarith [norm_nonneg (x - peak i)]) (by norm_num)

omit [Fintype L] [DecidableEq L] in
/-- A property which holds along a path starting at `z` holds near `z`. -/
private theorem of_path {z : L → ℝ} {P : (L → ℝ) → Prop} {γ : ℝ → L → ℝ} (hγ : Continuous γ)
    (h0 : γ 0 = z) (h : ∀ᶠ s in 𝓝[>] (0 : ℝ), P (γ s)) {D : Set (L → ℝ)} (hD : D ∈ 𝓝 z) :
    ∃ y ∈ D, P y := by
  have h1 : ∀ᶠ s in 𝓝[>] (0 : ℝ), γ s ∈ D :=
    (hγ.tendsto' 0 z h0).eventually_mem hD |>.filter_mono nhdsWithin_le_nhds
  obtain ⟨s, hs1, hs2⟩ := (h1.and h).exists
  exact ⟨_, hs1, hs2⟩

private theorem small {c : ℝ} (hc : 0 < c) : ∀ᶠ s in 𝓝[>] (0 : ℝ), 0 < s ∧ s < c :=
  Ioo_mem_nhdsGT hc

/-- Near a point of the leg of `r` there are points of greater height. -/
theorem exists_up_root {z : L → ℝ} (hz : z ∈ cube L) (h1 : z r < 1) (h : 0 < base r z r)
    {D : Set (L → ℝ)} (hD : D ∈ 𝓝 z) : ∃ y ∈ D, y ∈ cube L ∧ base r z r < base r y r := by
  rw [base_self, lt_max_iff, or_iff_left (lt_irrefl _)] at h
  refine of_path (γ := fun s ↦ Function.update z r (z r + s)) (by fun_prop) (by simp) ?_ hD
  filter_upwards [small (sub_pos.mpr h1)] with s hs
  refine ⟨fun i ↦ ?_, ?_⟩
  · rcases eq_or_ne i r with rfl | hi
    · rw [Function.update_self]
      exact ⟨by linarith [(hz i).1], by linarith⟩
    · rw [Function.update_of_ne hi]
      exact hz i
  · rw [base_self, base_self, Function.update_self]
    exact max_lt ((by linarith : _ < 2 * (z r + s) - 1).trans_le (le_max_left _ _))
      ((by linarith : _ < 2 * (z r + s) - 1).trans_le (le_max_left _ _))

/-- Near a point of the leg of `j ≠ r` other than the peak there are points of greater height. -/
theorem exists_up {j : L} (hj : j ≠ r) {z : L → ℝ} (hz : z ∈ cube L) (h1 : z ≠ peak j)
    (h : 0 < base r z j) {D : Set (L → ℝ)} (hD : D ∈ 𝓝 z) :
    ∃ y ∈ D, y ∈ cube L ∧ base r z j < base r y j := by
  refine of_path (γ := fun s ↦ z + s • (peak j - z)) (by fun_prop) (by simp) ?_ hD
  filter_upwards [small one_pos] with s hs
  have h2 : z + s • (peak j - z) - peak j = (1 - s) • (z - peak j) := by module
  have h3 : 0 < ‖z - peak j‖ := norm_pos_iff.mpr (sub_ne_zero.mpr h1)
  refine ⟨fun i ↦ ?_, ?_⟩
  · have h4 := hz i
    have h5 := peak_mem j i
    change z i + s * (peak j i - z i) ∈ _
    constructor <;> nlinarith [h4.1, h4.2, h5.1, h5.2]
  · rw [base_ne hj, lt_max_iff, or_iff_left (lt_irrefl _)] at h
    rw [base_ne hj, base_ne hj, h2, norm_smul, Real.norm_eq_abs, abs_of_pos (by linarith),
      max_eq_left h.le]
    exact lt_max_of_lt_left (by nlinarith)

/-- Near each point of a leg there are points of smaller height. -/
theorem exists_down {j : L} {z : L → ℝ} (hz : z ∈ cube L) (h : 0 < base r z j)
    {D : Set (L → ℝ)} (hD : D ∈ 𝓝 z) : ∃ y ∈ D, y ∈ cube L ∧ base r y j < base r z j := by
  by_cases hjr : j = r
  · subst hjr
    rw [base_self, lt_max_iff, or_iff_left (lt_irrefl _)] at h
    refine of_path (γ := fun s ↦ Function.update z j (z j - s)) (by fun_prop) (by simp) ?_ hD
    filter_upwards [small (show (0 : ℝ) < 1 / 4 by norm_num)] with s hs
    refine ⟨fun i ↦ ?_, ?_⟩
    · rcases eq_or_ne i j with rfl | hi
      · rw [Function.update_self]
        exact ⟨by linarith, by linarith [(hz i).2]⟩
      · rw [Function.update_of_ne hi]
        exact hz i
    · rw [base_self, base_self, Function.update_self, max_eq_left (by linarith : 0 ≤ 2 * z j - 1)]
      exact max_lt (by linarith) h
  · have hpos := pos_ne hjr h
    have h' := h
    rw [base_ne hjr, lt_max_iff, or_iff_left (lt_irrefl _)] at h'
    by_cases h1 : z = peak j
    · subst h1
      refine of_path (γ := fun s ↦ peak j + s • Pi.single j 1) (by fun_prop) (by simp) ?_ hD
      filter_upwards [small (show (0 : ℝ) < 1 / 4 by norm_num)] with s hs
      refine ⟨fun i ↦ ?_, ?_⟩
      · rw [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
        rcases eq_or_ne i j with rfl | hi
        · rw [peak_self, Pi.single_eq_same]
          constructor <;> linarith
        · rw [peak_ne hi, Pi.single_eq_of_ne hi]
          norm_num
      · rw [base_ne hjr, base_ne hjr, add_sub_cancel_left, sub_self, norm_zero, norm_smul,
          Pi.norm_single, norm_one, mul_one, Real.norm_eq_abs, abs_of_pos hs.1]
        exact (max_lt (by linarith) (by norm_num)).trans_le (le_max_left _ _)
    · refine of_path (γ := fun s ↦ z + s • (z - peak j)) (by fun_prop) (by simp) ?_ hD
      filter_upwards [small one_pos] with s hs
      have h2 : z + s • (z - peak j) - peak j = (1 + s) • (z - peak j) := by module
      have h3 : 0 < ‖z - peak j‖ := norm_pos_iff.mpr (sub_ne_zero.mpr h1)
      refine ⟨fun i ↦ ?_, ?_⟩
      · have h4 := hz i
        have h5 := hpos i
        change z i + s * (z i - peak j i) ∈ _
        rw [abs_lt] at h5
        rcases eq_or_ne i j with rfl | hi
        · rw [peak_self] at h5 ⊢
          constructor <;> nlinarith
        · rw [peak_ne hi] at h5 ⊢
          constructor <;> nlinarith [h4.1]
      · rw [base_ne hjr, base_ne hjr, h2, norm_smul, Real.norm_eq_abs, abs_of_pos (by linarith),
          max_eq_left h'.le]
        exact max_lt (by nlinarith) h'

theorem isShift_refl : IsShift r (Homeomorph.refl (L → ℝ)) :=
  ⟨fun _ _ ↦ rfl, fun _ hx i ↦ base_le hx i⟩

theorem IsShift.mem_inner {ψ : (L → ℝ) ≃ₜ (L → ℝ)} (h : IsShift r ψ) {x : L → ℝ}
    (hx : x ∈ inner L) : ψ x ∈ inner L := by
  by_contra h1
  have h2 : ψ x = x := ψ.injective (h.out _ h1)
  exact h1 (h2.symm ▸ hx)

theorem IsShift.mem_cube {ψ : (L → ℝ) ≃ₜ (L → ℝ)} (h : IsShift r ψ) {x : L → ℝ}
    (hx : x ∈ cube L) : ψ x ∈ cube L := by
  by_cases h1 : x ∈ inner L
  · exact inner_subset (h.mem_inner h1)
  · rwa [h.out x h1]

/-- Near a point of the cube over the centre there is a point of the interior over the centre. -/
private theorem exists_inner {x : L → ℝ} (hx : x ∈ cube L) (h : ∀ i, base r x i = 0)
    {D : Set (L → ℝ)} (hD : D ∈ 𝓝 x) : ∃ y ∈ D, y ∈ inner L ∧ ∀ i, base r y i = 0 := by
  refine of_path (γ := fun s i ↦ max s (min (1 - s) (x i))) (by fun_prop) ?_ ?_ hD
  · ext i
    rw [sub_zero, min_eq_right (hx i).2, max_eq_right (hx i).1]
  filter_upwards [small (show (0 : ℝ) < 1 / 8 by norm_num)] with s hs
  have hup {i : L} {c : ℝ} (hc : c ≤ 7 / 8) (h1 : c ≤ x i) : c ≤ max s (min (1 - s) (x i)) :=
    le_max_of_le_right (le_min (by linarith) h1)
  have hdown {i : L} {c : ℝ} (hc : 1 / 8 ≤ c) (h1 : x i ≤ c) :
      max s (min (1 - s) (x i)) ≤ c := max_le (by linarith) (min_le_of_right_le h1)
  refine ⟨fun i ↦ ⟨lt_max_of_lt_left hs.1, max_lt (by linarith)
    (min_lt_of_left_lt (by linarith))⟩, fun i ↦ ?_⟩
  by_cases hir : i = r
  · subst hir
    have h1 := h i
    rw [base_self, max_eq_right_iff] at h1
    rw [base_self, max_eq_right]
    linarith [hdown (i := i) (c := 1 / 2) (by norm_num) (by linarith)]
  · obtain ⟨k, hk⟩ := exists_far hir (h i)
    refine base_eq_zero hir k ?_
    rcases eq_or_ne k i with rfl | hki
    · rw [peak_self] at hk ⊢
      rcases le_abs.mp hk with h1 | h1
      · have h2 := hup (i := k) (c := 5 / 8) (by norm_num) (by linarith)
        exact le_abs.mpr (.inl (by linarith))
      · have h2 := hdown (i := k) (c := 3 / 8) (by norm_num) (by linarith)
        exact le_abs.mpr (.inr (by linarith))
    · rw [peak_ne hki, sub_zero, abs_of_nonneg (hx k).1] at hk
      rw [peak_ne hki, sub_zero]
      exact (hup (by norm_num) hk).trans (le_abs_self _)

/-- A point of the interior over the centre from which a given leg is accessible. -/
private theorem exists_access (j : L) : ∃ b ∈ inner L, 1 / 8 ≤ b r ∧ b r ≤ 1 / 2 ∧
    ∀ D ∈ 𝓝 b, ∃ y ∈ D, 0 < base r y j := by
  by_cases hj : j = r
  · subst hj
    refine ⟨fun _ ↦ 1 / 2, fun _ ↦ by norm_num, by norm_num, le_rfl, fun D hD ↦ ?_⟩
    refine of_path (γ := fun s _ ↦ 1 / 2 + s) (by fun_prop) (by ext; simp) ?_ hD
    filter_upwards [small one_pos] with s hs
    rw [base_self]
    exact lt_max_of_lt_left (by linarith)
  · refine ⟨peak j + fun _ ↦ 1 / 8, fun i ↦ ?_, ?_, ?_, fun D hD ↦ ?_⟩
    · rw [Pi.add_apply]
      rcases eq_or_ne i j with rfl | hi
      · rw [peak_self]; norm_num
      · rw [peak_ne hi]; norm_num
    · rw [Pi.add_apply, peak_ne (Ne.symm hj)]; norm_num
    · rw [Pi.add_apply, peak_ne (Ne.symm hj)]; norm_num
    · refine of_path (γ := fun s ↦ peak j + fun _ ↦ 1 / 8 - s) (by fun_prop) (by simp) ?_ hD
      filter_upwards [small (show (0 : ℝ) < 1 / 8 by norm_num)] with s hs
      rw [base_ne hj, add_sub_cancel_left]
      refine lt_max_of_lt_left (sub_pos.mpr ((pi_norm_lt_iff (by norm_num)).mpr fun _ ↦ ?_))
      rw [Real.norm_eq_abs, abs_of_pos (by linarith)]
      linarith

/-- A shift can be changed by a small amount so that a given leg is reached near a given point
over the centre. -/
theorem IsShift.exists_step {ψ : (L → ℝ) ≃ₜ (L → ℝ)} (h : IsShift r ψ) (j : L) {x : L → ℝ}
    (hx : x ∈ cube L) (hx0 : ∀ i, base r (ψ x) i = 0) {D : Set (L → ℝ)} (hD : IsOpen D)
    (hxD : x ∈ D) {ε : ℝ} (hε : 0 < ε) : ∃ ψ' : (L → ℝ) ≃ₜ (L → ℝ), IsShift r ψ' ∧
      (∀ y i, |base r (ψ' y) i - base r (ψ y) i| ≤ ε) ∧
        ∃ y ∈ D, y ∈ cube L ∧ 0 < base r (ψ' y) j := by
  obtain ⟨y₀, hy₀D, hy₀, hy₀0⟩ := exists_inner (h.mem_cube hx) hx0
    ((hD.preimage ψ.symm.continuous).mem_nhds (by rwa [mem_preimage, ψ.symm_apply_apply]))
  obtain ⟨b, hb, hb1, hb2, hbj⟩ := exists_access (r := r) j
  let y₁ : L → ℝ := Function.update y₀ r (1 / 4)
  have hself : y₁ r = 1 / 4 := Function.update_self _ _ _
  let H : Set (L → ℝ) := {y | y ∈ inner L ∧ y r ∈ Icc (1 / 8 : ℝ) (1 / 2)}
  have hinner : Convex ℝ (inner L) := by
    have h1 : inner L = univ.pi fun _ ↦ Ioo (0 : ℝ) 1 := by ext; simp [inner]
    rw [h1]
    exact convex_pi fun _ _ ↦ convex_Ioo _ _
  have hH : Convex ℝ H := hinner.inter
    ((convex_Icc _ _).is_linear_preimage (IsLinearMap.mk (fun _ _ ↦ rfl) fun _ _ ↦ rfl))
  have hH0 {y : L → ℝ} (hy : y ∈ H) (i : L) : base r y i = 0 := by
    by_cases hir : i = r
    · subst hir
      rw [base_self, max_eq_right (by linarith [hy.2.2])]
    · refine base_eq_zero hir r ?_
      rw [peak_ne (Ne.symm hir), sub_zero]
      exact hy.2.1.trans (le_abs_self _)
  have hy₁ : y₁ ∈ H := by
    refine ⟨fun i ↦ ?_, by rw [hself]; norm_num⟩
    rcases eq_or_ne i r with rfl | hi
    · rw [hself]; norm_num
    · rw [show y₁ i = y₀ i from Function.update_of_ne hi _ _]
      exact hy₀ i
  let P : Set (L → ℝ) := segment ℝ y₀ y₁ ∪ segment ℝ y₁ b
  have hP : IsCompact P := by
    refine IsCompact.union ?_ ?_ <;>
    · rw [segment_eq_image_lineMap]
      exact isCompact_Icc.image (by fun_prop)
  have hPc : IsPreconnected P := (convex_segment y₀ y₁).isPreconnected.union y₁
    (right_mem_segment ℝ _ _) (left_mem_segment ℝ _ _) (convex_segment y₁ b).isPreconnected
  have hP0 {y : L → ℝ} (hy : y ∈ P) : y ∈ inner L ∧ ∀ i, base r y i = 0 := by
    rcases hy with hy | hy
    · refine ⟨hinner.segment_subset hy₀ hy₁.1 hy, fun i ↦ ?_⟩
      obtain ⟨s, t, hs, ht, hst, rfl⟩ := hy
      have hr : (s • y₀ + t • y₁) r = s * y₀ r + t * (1 / 4) := by
        rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply, hself, smul_eq_mul, smul_eq_mul]
      by_cases hir : i = r
      · subst hir
        have h1 := hy₀0 i
        rw [base_self, max_eq_right_iff] at h1
        rw [base_self, hr, max_eq_right (by nlinarith)]
      · obtain ⟨k, hk⟩ := exists_far hir (hy₀0 i)
        rcases eq_or_ne k r with rfl | hkr
        · rw [peak_ne (Ne.symm hir), sub_zero, abs_of_pos (hy₀ k).1] at hk
          refine base_eq_zero hir k ?_
          rw [peak_ne (Ne.symm hir), sub_zero, hr]
          exact (by nlinarith : (1 : ℝ) / 8 ≤ s * y₀ k + t * (1 / 4)).trans (le_abs_self _)
        · refine base_eq_zero hir k ?_
          have h1 : (s • y₀ + t • y₁) k = y₀ k := by
            rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply,
              show y₁ k = y₀ k from Function.update_of_ne hkr _ _, ← add_smul, hst, one_smul]
          rwa [h1]
    · have h1 := hH.segment_subset hy₁ ⟨hb, hb1, hb2⟩ hy
      exact ⟨h1.1, hH0 h1⟩
  have hsymm {y : L → ℝ} (hy : y ∈ inner L) : ψ.symm y ∈ inner L := by
    by_contra h1
    have h2 := h.out _ h1
    rw [ψ.apply_symm_apply] at h2
    exact h1 (h2 ▸ hy)
  obtain ⟨μ, hμ, hμP⟩ : ∃ μ : ℝ, 0 < μ ∧ ∀ y ∈ P, ∀ i, μ ≤ ψ.symm y i := by
    choose μ hμ hμP using fun i : L ↦ hP.exists_forall_le' (a := (0 : ℝ))
      (f := fun y ↦ ψ.symm y i) (by fun_prop) fun y hy ↦ (hsymm (hP0 hy).1 i).1
    have : Nonempty L := ⟨r⟩
    obtain ⟨i₀, hi₀⟩ := Finite.exists_min μ
    exact ⟨μ i₀, hμ i₀, fun y hy i ↦ (hi₀ i).trans (hμP i y hy)⟩
  let G : Set (L → ℝ) := inner L ∩ ⋂ i, ({y | base r y i < min ε (μ / 2)} ∩
    {y | μ / 2 < ψ.symm y i})
  have hG : IsOpen G := isOpen_inner.inter (isOpen_iInter_of_finite fun i ↦
    (isOpen_lt (by fun_prop) continuous_const).inter (isOpen_lt continuous_const (by fun_prop)))
  have hPG : P ⊆ G := fun y hy ↦ ⟨(hP0 hy).1, mem_iInter.mpr fun i ↦ ⟨by
    rw [mem_ofPred_eq, (hP0 hy).2 i]
    exact lt_min hε (half_pos hμ), (half_lt_self hμ).trans_le (hμP y hy i)⟩⟩
  have hbP : b ∈ P := .inr (right_mem_segment ℝ _ _)
  obtain ⟨ρ, hρ, hball⟩ := Metric.isOpen_iff.mp hG b (hPG hbP)
  obtain ⟨q, hq, hqj⟩ := hbj _ (ball_mem_nhds b hρ)
  obtain ⟨χ, hχ, hout⟩ := SupportedMoves.exists_move hG (P := P ∪ ball b ρ)
    (hPc.union b hbP (mem_ball_self hρ) (convex_ball b ρ).isPreconnected)
    (union_subset hPG hball) (p := y₀) (q := q) (.inl (.inl (left_mem_segment ℝ _ _))) (.inr hq)
  have hχG {y : L → ℝ} (hy : y ∈ G) : χ y ∈ G := by
    by_contra h1
    have h2 : χ y = y := χ.injective (hout _ h1)
    exact h1 (h2.symm ▸ hy)
  refine ⟨ψ.trans χ, ⟨fun y hy ↦ ?_, fun y hy i ↦ ?_⟩, fun y i ↦ ?_, ψ.symm y₀, hy₀D,
    inner_subset (hsymm hy₀), ?_⟩
  · rw [Homeomorph.trans_apply, h.out y hy, hout y fun h1 ↦ hy h1.1]
  · rw [Homeomorph.trans_apply]
    by_cases h1 : ψ y ∈ G
    · have h2 : base r (χ (ψ y)) i < min ε (μ / 2) := (mem_iInter.mp (hχG h1).2 i).1
      have h3 : μ / 2 < ψ.symm (ψ y) i := (mem_iInter.mp h1.2 i).2
      rw [ψ.symm_apply_apply] at h3
      exact (h2.trans_le (min_le_right _ _)).le.trans h3.le
    · rw [hout _ h1]
      exact h.low y hy i
  · rw [Homeomorph.trans_apply]
    by_cases h1 : ψ y ∈ G
    · have h2 : base r (χ (ψ y)) i < min ε (μ / 2) := (mem_iInter.mp (hχG h1).2 i).1
      have h3 : base r (ψ y) i < min ε (μ / 2) := (mem_iInter.mp h1.2 i).1
      replace h2 := h2.trans_le (min_le_left _ _)
      replace h3 := h3.trans_le (min_le_left _ _)
      rw [abs_sub_le_iff]
      constructor <;> linarith [base_nonneg (r := r) (χ (ψ y)) i, base_nonneg (r := r) (ψ y) i]
    · rw [hout _ h1, sub_self, abs_zero]
      exact hε.le
  · rwa [Homeomorph.trans_apply, ψ.apply_symm_apply, hχ]

end TopologyByExample.StarCube

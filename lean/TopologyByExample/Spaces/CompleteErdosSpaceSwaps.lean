/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompleteErdosTruncation

/-!
# Conditional coordinate swaps of complete dyadic Erdős space

Every nonzero permitted coordinate value is isolated among the permitted values. So for two
coordinates `i ≠ j` and two nonzero values `a`, `b`, the set of points carrying `a` and `b` in
the coordinates `i` and `j`, in either order, is clopen. Exchanging the two coordinates on this
set and doing nothing elsewhere is a norm-preserving involutive homeomorphism, which moves each
point by at most `2 |a - b|`.

We also record that the coordinates of a compact family of points are uniformly small far out.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped lp ENNReal

namespace TopologyByExample.CompleteErdosSpace

/-- Permute the coordinates of a square-summable sequence. -/
def permuteAmbient (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) : ℓ²(ℕ, ℝ) :=
  ⟨fun n ↦ x (σ n), by
    have hp : (0 : ℝ) < (2 : ℝ≥0∞).toReal := by norm_num
    change Memℓp (fun n ↦ x (σ n)) 2
    rw [memℓp_gen_iff hp]
    exact (σ.summable_iff (f := fun n ↦ ‖x n‖ ^ (2 : ℝ≥0∞).toReal)).mpr
      ((memℓp_gen_iff hp).mp x.property)⟩

/-- Coordinates of a permuted sequence. -/
@[simp] theorem permuteAmbient_apply (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) (n : ℕ) :
    permuteAmbient σ x n = x (σ n) := rfl

/-- Permuting coordinates preserves the norm. -/
theorem norm_permuteAmbient (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) :
    ‖permuteAmbient σ x‖ = ‖x‖ := by
  have hp : (0 : ℝ) < (2 : ℝ≥0∞).toReal := by norm_num
  rw [lp.norm_eq_tsum_rpow hp (permuteAmbient σ x), lp.norm_eq_tsum_rpow hp x]
  congr 1
  exact σ.tsum_eq (fun n ↦ ‖x n‖ ^ (2 : ℝ≥0∞).toReal)

/-- Permuting coordinates is an isometry. -/
theorem isometry_permuteAmbient (σ : Equiv.Perm ℕ) : Isometry (permuteAmbient σ) := by
  rw [isometry_iff_dist_eq]
  intro x y
  rw [dist_eq_norm, dist_eq_norm]
  have hsub : permuteAmbient σ x - permuteAmbient σ y = permuteAmbient σ (x - y) := by
    apply lp.ext
    funext n
    rfl
  rw [hsub, norm_permuteAmbient]

/-- Each coordinate is continuous on complete dyadic Erdős space. -/
theorem continuous_coordinate (n : ℕ) :
    Continuous fun x : CompleteErdosSpace ↦ x.val n :=
  (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous.comp continuous_subtypeVal

/-- Permute the coordinates of a point of complete dyadic Erdős space. -/
def permute (σ : Equiv.Perm ℕ) (x : CompleteErdosSpace) : CompleteErdosSpace :=
  ⟨permuteAmbient σ x.val, fun n ↦ x.property (σ n)⟩

/-- Coordinates of a permuted point. -/
@[simp] theorem permute_apply (σ : Equiv.Perm ℕ) (x : CompleteErdosSpace) (n : ℕ) :
    (permute σ x).val n = x.val (σ n) := rfl

/-- Permuting coordinates is continuous. -/
theorem continuous_permute (σ : Equiv.Perm ℕ) : Continuous (permute σ) :=
  ((isometry_permuteAmbient σ).continuous.comp continuous_subtypeVal).subtype_mk _

/-- A nonzero permitted value is the only permitted value within half of itself. -/
theorem eq_of_mem_dyadicValues_of_abs_sub_lt {t : ℝ} (ht : t ∈ dyadicValues) (m : ℕ)
    (h : |t - (1 / 2 : ℝ) ^ m| < (1 / 2 : ℝ) ^ m / 2) : t = (1 / 2 : ℝ) ^ m := by
  have hm : (0 : ℝ) < (1 / 2) ^ m := by positivity
  rcases ht with rfl | ⟨n, rfl⟩
  · rw [zero_sub, abs_neg, abs_of_pos hm] at h
    linarith
  · rcases lt_trichotomy n m with hnm | rfl | hnm
    · exfalso
      have hle : (1 / 2 : ℝ) ^ m * 2 ≤ (1 / 2) ^ n := by
        have : (1 / 2 : ℝ) ^ m = (1 / 2) ^ (m - (n + 1)) * (1 / 2) ^ (n + 1) := by
          rw [← pow_add]; congr 1; omega
        rw [this, pow_succ]
        have h1 : (1 / 2 : ℝ) ^ (m - (n + 1)) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
        have h2 : (0 : ℝ) ≤ (1 / 2) ^ n := by positivity
        nlinarith
      rw [abs_of_nonneg (by linarith)] at h
      linarith
    · rfl
    · exfalso
      have hle : (1 / 2 : ℝ) ^ n * 2 ≤ (1 / 2) ^ m := by
        have : (1 / 2 : ℝ) ^ n = (1 / 2) ^ (n - (m + 1)) * (1 / 2) ^ (m + 1) := by
          rw [← pow_add]; congr 1; omega
        rw [this, pow_succ]
        have h1 : (1 / 2 : ℝ) ^ (n - (m + 1)) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
        have h2 : (0 : ℝ) ≤ (1 / 2) ^ m := by positivity
        nlinarith
      have hn : (0 : ℝ) < (1 / 2) ^ n := by positivity
      rw [abs_of_neg (by linarith)] at h
      linarith

/-- Points with a prescribed nonzero value in a given coordinate form a clopen set. -/
theorem isClopen_coordinate_eq (i m : ℕ) :
    IsClopen {x : CompleteErdosSpace | x.val i = (1 / 2 : ℝ) ^ m} := by
  refine ⟨isClosed_eq (continuous_coordinate i) continuous_const, ?_⟩
  have he : {x : CompleteErdosSpace | x.val i = (1 / 2 : ℝ) ^ m} =
      {x | |x.val i - (1 / 2 : ℝ) ^ m| < (1 / 2 : ℝ) ^ m / 2} := by
    ext x
    constructor
    · intro hx
      change x.val i = _ at hx
      change |x.val i - _| < _
      rw [hx, sub_self, abs_zero]
      positivity
    · exact fun hx ↦ eq_of_mem_dyadicValues_of_abs_sub_lt (x.property i) m hx
  rw [he]
  exact isOpen_lt (continuous_abs.comp ((continuous_coordinate i).sub continuous_const))
    continuous_const

/-- The points carrying the values `a` and `b` in the coordinates `i` and `j`, in either
order. -/
def swapGuard (i j : ℕ) (a b : ℝ) : Set CompleteErdosSpace :=
  {x | (x.val i = a ∧ x.val j = b) ∨ (x.val i = b ∧ x.val j = a)}

/-- For nonzero permitted values the guard set is clopen. -/
theorem isClopen_swapGuard (i j m n : ℕ) :
    IsClopen (swapGuard i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)) :=
  ((isClopen_coordinate_eq i m).inter (isClopen_coordinate_eq j n)).union
    ((isClopen_coordinate_eq i n).inter (isClopen_coordinate_eq j m))

/-- Exchanging the coordinates `i` and `j` maps the guard set into itself. -/
theorem permute_mem_swapGuard {i j : ℕ} {a b : ℝ} {x : CompleteErdosSpace}
    (hx : x ∈ swapGuard i j a b) : permute (Equiv.swap i j) x ∈ swapGuard i j a b := by
  simp only [swapGuard, mem_ofPred_eq, permute_apply, Equiv.swap_apply_left,
    Equiv.swap_apply_right] at hx ⊢
  tauto

/-- Exchanging two coordinates twice gives back the original point. -/
theorem permute_swap_involutive (i j : ℕ) : Function.Involutive (permute (Equiv.swap i j)) := by
  intro x
  apply Subtype.ext
  apply lp.ext
  funext k
  simp

open Classical in
/-- Exchange the coordinates `i` and `j` on the part of the guard set inside a frame `F`, and fix
every other point. -/
def frameSwapFun (F : Set CompleteErdosSpace) (i j : ℕ) (a b : ℝ) (x : CompleteErdosSpace) :
    CompleteErdosSpace :=
  if x ∈ swapGuard i j a b ∩ F then permute (Equiv.swap i j) x else x

/-- On the framed guard set the two coordinates are exchanged. -/
theorem frameSwapFun_of_mem {F : Set CompleteErdosSpace} {i j : ℕ} {a b : ℝ}
    {x : CompleteErdosSpace} (hx : x ∈ swapGuard i j a b ∩ F) :
    frameSwapFun F i j a b x = permute (Equiv.swap i j) x := by
  simp [frameSwapFun, hx]

/-- Off the framed guard set every point is fixed. -/
theorem frameSwapFun_of_notMem {F : Set CompleteErdosSpace} {i j : ℕ} {a b : ℝ}
    {x : CompleteErdosSpace} (hx : x ∉ swapGuard i j a b ∩ F) : frameSwapFun F i j a b x = x := by
  simp [frameSwapFun, hx]

/-- A framed swap is an involution when the frame is invariant under the exchange. -/
theorem frameSwapFun_involutive {F : Set CompleteErdosSpace} {i j : ℕ} (a b : ℝ)
    (hinv : ∀ x ∈ F, permute (Equiv.swap i j) x ∈ F) :
    Function.Involutive (frameSwapFun F i j a b) := by
  intro x
  by_cases hx : x ∈ swapGuard i j a b ∩ F
  · rw [frameSwapFun_of_mem hx, frameSwapFun_of_mem ⟨permute_mem_swapGuard hx.1, hinv x hx.2⟩,
      permute_swap_involutive]
  · rw [frameSwapFun_of_notMem hx, frameSwapFun_of_notMem hx]

/-- A framed swap with a clopen frame is continuous. -/
theorem continuous_frameSwapFun {F : Set CompleteErdosSpace} (hF : IsClopen F) (i j m n : ℕ) :
    Continuous (frameSwapFun F i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)) := by
  classical
  apply Continuous.if _ (continuous_permute _) continuous_id
  intro x hx
  change x ∈ frontier (swapGuard i j _ _ ∩ F) at hx
  rw [((isClopen_swapGuard i j m n).inter hF).frontier_eq] at hx
  exact hx.elim

/-- The conditional exchange of the coordinates `i` and `j`, performed exactly on the points of
a clopen invariant frame `F` carrying the values `(1 / 2) ^ m` and `(1 / 2) ^ n` there in either
order. -/
def frameSwap (i j m n : ℕ) (F : Set CompleteErdosSpace) (hF : IsClopen F)
    (hinv : ∀ x ∈ F, permute (Equiv.swap i j) x ∈ F) :
    CompleteErdosSpace ≃ₜ CompleteErdosSpace where
  toFun := frameSwapFun F i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)
  invFun := frameSwapFun F i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)
  left_inv := frameSwapFun_involutive _ _ hinv
  right_inv := frameSwapFun_involutive _ _ hinv
  continuous_toFun := continuous_frameSwapFun hF i j m n
  continuous_invFun := continuous_frameSwapFun hF i j m n

section frameSwap

variable {i j m n : ℕ} {F : Set CompleteErdosSpace} {hF : IsClopen F}
  {hinv : ∀ x ∈ F, permute (Equiv.swap i j) x ∈ F}

/-- The framed swap preserves the norm. -/
theorem norm_frameSwap (x : CompleteErdosSpace) :
    ‖(frameSwap i j m n F hF hinv x).val‖ = ‖x.val‖ := by
  change ‖(frameSwapFun F i j _ _ x).val‖ = _
  by_cases hx : x ∈ swapGuard i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n) ∩ F
  · rw [frameSwapFun_of_mem hx]
    exact norm_permuteAmbient _ _
  · rw [frameSwapFun_of_notMem hx]

/-- A point outside the guard set is fixed by the framed swap. -/
theorem frameSwap_of_notMem {x : CompleteErdosSpace}
    (hx : x ∉ swapGuard i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)) :
    frameSwap i j m n F hF hinv x = x :=
  frameSwapFun_of_notMem fun h ↦ hx h.1

/-- A point outside the frame is fixed by the framed swap. -/
theorem frameSwap_of_notMem_frame {x : CompleteErdosSpace} (hx : x ∉ F) :
    frameSwap i j m n F hF hinv x = x :=
  frameSwapFun_of_notMem fun h ↦ hx h.2

/-- On the framed guard set the two coordinates are exchanged. -/
theorem frameSwap_apply_of_mem {x : CompleteErdosSpace}
    (hx : x ∈ swapGuard i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)) (hxF : x ∈ F) (k : ℕ) :
    (frameSwap i j m n F hF hinv x).val k = x.val (Equiv.swap i j k) := by
  change (frameSwapFun F i j _ _ x).val k = _
  rw [frameSwapFun_of_mem ⟨hx, hxF⟩, permute_apply]

end frameSwap

/-- The conditional exchange of the coordinates `i` and `j`, performed exactly on the points
carrying the values `(1 / 2) ^ m` and `(1 / 2) ^ n` there in either order. -/
def condSwap (i j m n : ℕ) : CompleteErdosSpace ≃ₜ CompleteErdosSpace :=
  frameSwap i j m n univ isClopen_univ fun _ _ ↦ trivial

/-- The conditional exchange preserves the norm. -/
theorem norm_condSwap (i j m n : ℕ) (x : CompleteErdosSpace) :
    ‖(condSwap i j m n x).val‖ = ‖x.val‖ :=
  norm_frameSwap x

/-- A point outside the guard set is fixed. -/
theorem condSwap_of_notMem {i j m n : ℕ} {x : CompleteErdosSpace}
    (hx : x ∉ swapGuard i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)) : condSwap i j m n x = x :=
  frameSwap_of_notMem hx

/-- On the guard set the two coordinates are exchanged. -/
theorem condSwap_apply_of_mem {i j m n : ℕ} {x : CompleteErdosSpace}
    (hx : x ∈ swapGuard i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)) (k : ℕ) :
    (condSwap i j m n x).val k = x.val (Equiv.swap i j k) :=
  frameSwap_apply_of_mem hx (mem_univ x) k

/-- Exchanging two coordinates moves a point by at most twice their difference. -/
theorem dist_permute_swap_le (i j : ℕ) (x : CompleteErdosSpace) :
    dist (permute (Equiv.swap i j) x) x ≤ 2 * |x.val i - x.val j| := by
  by_cases hij : i = j
  · subst hij
    rw [Equiv.swap_self, show permute (Equiv.refl ℕ) x = x from rfl, dist_self]
    positivity
  change dist (permute (Equiv.swap i j) x).val x.val ≤ _
  rw [dist_eq_norm]
  have he : (permute (Equiv.swap i j) x).val - x.val =
      lp.single 2 i (x.val j - x.val i) + lp.single 2 j (x.val i - x.val j) := by
    apply lp.ext
    funext k
    simp only [lp.coeFn_sub, lp.coeFn_add, Pi.sub_apply, Pi.add_apply, lp.single_apply]
    change x.val (Equiv.swap i j k) - x.val k = _
    by_cases hki : k = i
    · subst hki
      simp [hij]
    by_cases hkj : k = j
    · subst hkj
      simp [hij]
    rw [Equiv.swap_apply_of_ne_of_ne hki hkj]
    simp [hki, hkj]
  rw [he]
  apply (norm_add_le _ _).trans
  rw [lp.norm_single (by norm_num), lp.norm_single (by norm_num), Real.norm_eq_abs,
    Real.norm_eq_abs, abs_sub_comm (x.val j)]
  linarith

/-- The framed swap moves every point by at most twice the difference of the two values. -/
theorem dist_frameSwap_le (i j m n : ℕ) (F : Set CompleteErdosSpace) (hF : IsClopen F)
    (hinv : ∀ x ∈ F, permute (Equiv.swap i j) x ∈ F) (x : CompleteErdosSpace) :
    dist (frameSwap i j m n F hF hinv x) x ≤ 2 * |(1 / 2 : ℝ) ^ m - (1 / 2 : ℝ) ^ n| := by
  change dist (frameSwapFun F i j _ _ x) x ≤ _
  by_cases hx : x ∈ swapGuard i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n) ∩ F
  · rw [frameSwapFun_of_mem hx]
    apply (dist_permute_swap_le i j x).trans
    rcases hx.1 with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [h1, h2]
    · rw [h1, h2, abs_sub_comm]
  · rw [frameSwapFun_of_notMem hx, dist_self]
    positivity

/-- The conditional exchange moves every point by at most twice the difference of the two
values. -/
theorem dist_condSwap_le (i j m n : ℕ) (x : CompleteErdosSpace) :
    dist (condSwap i j m n x) x ≤ 2 * |(1 / 2 : ℝ) ^ m - (1 / 2 : ℝ) ^ n| :=
  dist_frameSwap_le i j m n _ _ _ x

/-- The points whose coordinates `1, …, M` all equal one. -/
def prefixFrame (M : ℕ) : Set CompleteErdosSpace := {x | ∀ k, 1 ≤ k → k ≤ M → x.val k = 1}

/-- The prefix frame is clopen. -/
theorem isClopen_prefixFrame (M : ℕ) : IsClopen (prefixFrame M) := by
  have he : prefixFrame M = ⋂ k ∈ Finset.Icc 1 M,
      {x : CompleteErdosSpace | x.val k = (1 / 2 : ℝ) ^ 0} := by
    ext x
    simp [prefixFrame, Finset.mem_Icc, and_imp]
  rw [he]
  exact isClopen_biInter_finset fun k _ ↦ isClopen_coordinate_eq k 0

/-- The prefix frame is invariant under exchanging two coordinates outside `1, …, M`. -/
theorem permute_mem_prefixFrame {M i j : ℕ} (hi : i = 0 ∨ M < i) (hj : j = 0 ∨ M < j)
    {x : CompleteErdosSpace} (hx : x ∈ prefixFrame M) :
    permute (Equiv.swap i j) x ∈ prefixFrame M := by
  intro k hk1 hkM
  rw [permute_apply, Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)]
  exact hx k hk1 hkM

/-- Points of the prefix frame have norm squared at least `M`. -/
theorem le_norm_sq_of_mem_prefixFrame {M : ℕ} {x : CompleteErdosSpace}
    (hx : x ∈ prefixFrame M) : (M : ℝ) ≤ ‖x.val‖ ^ 2 := by
  have hp : (0 : ℝ) < (2 : ℝ≥0∞).toReal := by norm_num
  have h := lp.sum_rpow_le_norm_rpow hp x.val (Finset.Icc 1 M)
  have h2 : (2 : ℝ≥0∞).toReal = ((2 : ℕ) : ℝ) := by norm_num
  rw [h2] at h
  simp only [Real.rpow_natCast] at h
  have h1 : ∀ k ∈ Finset.Icc 1 M, ‖x.val k‖ ^ 2 = 1 := by
    intro k hk
    rw [Finset.mem_Icc] at hk
    rw [hx k hk.1 hk.2, norm_one, one_pow]
  have hs : ∑ k ∈ Finset.Icc 1 M, ‖x.val k‖ ^ 2 = M := by
    rw [Finset.sum_congr rfl h1]
    simp
  rw [hs] at h
  exact h

/-- A compact family of points has uniformly small coordinates far out. -/
theorem exists_coordinate_lt_of_isCompact {C : Set CompleteErdosSpace} (hC : IsCompact C)
    {δ : ℝ} (hδ : 0 < δ) : ∃ N, ∀ c ∈ C, ∀ n ≥ N, |c.val n| < δ := by
  obtain ⟨t, htC, ht, hcover⟩ := hC.finite_cover_balls (e := δ / 2) (by positivity)
  have hy (y : CompleteErdosSpace) : ∃ N, ∀ n ≥ N, |y.val n| < δ / 2 := by
    obtain ⟨N, hN⟩ := ((tendsto_truncate y).eventually
      (Metric.ball_mem_nhds y (show 0 < δ / 2 by positivity))).exists
    refine ⟨N, fun n hn ↦ ?_⟩
    have h := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0)
      (y.val - (truncate N y).val) n
    simp only [lp.coeFn_sub, Pi.sub_apply, truncate_apply, show ¬ n < N by omega, ↓reduceIte,
      sub_zero, Real.norm_eq_abs] at h
    change dist (truncate N y).val y.val < _ at hN
    rw [dist_comm, dist_eq_norm] at hN
    exact h.trans_lt hN
  choose N hN using hy
  obtain ⟨M, hM⟩ := (ht.image N).bddAbove
  refine ⟨M, fun c hc n hn ↦ ?_⟩
  obtain ⟨y, hyt, hcy⟩ := mem_iUnion₂.mp (hcover hc)
  have hNy : N y ≤ M := hM ⟨y, hyt, rfl⟩
  have h1 := hN y n (by omega)
  have h2 := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0) (c.val - y.val) n
  rw [lp.coeFn_sub, Pi.sub_apply, Real.norm_eq_abs] at h2
  rw [Metric.mem_ball] at hcy
  change dist c.val y.val < _ at hcy
  rw [dist_eq_norm] at hcy
  calc |c.val n| ≤ |c.val n - y.val n| + |y.val n| := by
        have := abs_sub_abs_le_abs_sub (c.val n) (y.val n); linarith
    _ < δ / 2 + δ / 2 := add_lt_add_of_le_of_lt (h2.trans hcy.le) h1
    _ = δ := by ring

/-- The point whose coordinates are the successive powers of one half. -/
def geometricPoint : CompleteErdosSpace := binaryPoint fun _ ↦ true

/-- The coordinates of the geometric point. -/
@[simp] theorem geometricPoint_apply (n : ℕ) : geometricPoint.val n = (1 / 2 : ℝ) ^ n := by
  change ErdosSpace.inclusion (ErdosSpace.binaryPoint fun _ ↦ true) n = _
  rw [ErdosSpace.binaryPoint_apply]
  rfl

/-- The coordinates of the sum defining `framedPoint`. -/
theorem framedAmbient_apply (M n : ℕ) :
    (geometricPoint.val + ∑ k ∈ Finset.range (M + 1),
      lp.single 2 k (1 - (1 / 2 : ℝ) ^ k)) n = if n ≤ M then 1 else (1 / 2 : ℝ) ^ n := by
  change geometricPoint.val n + (∑ k ∈ Finset.range (M + 1),
    (lp.single 2 k (1 - (1 / 2 : ℝ) ^ k) : ℓ²(ℕ, ℝ))) n = _
  simp only [lp.coeFn_sum, Finset.sum_apply, lp.single_apply, geometricPoint_apply]
  simp only [Pi.single_apply, Finset.sum_ite_eq, Finset.mem_range]
  split_ifs <;> first | (exfalso; omega) | ring

/-- The point whose coordinates `0, …, M` equal one and whose later coordinates are the
successive powers of one half. -/
def framedPoint (M : ℕ) : CompleteErdosSpace :=
  ⟨geometricPoint.val + ∑ k ∈ Finset.range (M + 1), lp.single 2 k (1 - (1 / 2 : ℝ) ^ k),
    fun n ↦ by
      rw [framedAmbient_apply]
      split_ifs
      · exact Or.inr ⟨0, by norm_num⟩
      · exact Or.inr ⟨n, rfl⟩⟩

/-- The coordinates of the framed point. -/
@[simp] theorem framedPoint_apply (M n : ℕ) :
    (framedPoint M).val n = if n ≤ M then 1 else (1 / 2 : ℝ) ^ n :=
  framedAmbient_apply M n

/-- The framed point lies in the prefix frame. -/
theorem framedPoint_mem_prefixFrame (M : ℕ) : framedPoint M ∈ prefixFrame M := by
  intro k _ hk
  simp [framedPoint_apply, hk]

end TopologyByExample.CompleteErdosSpace

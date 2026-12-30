/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Decomposition
import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
import TopologyByExample.OpenProblems.Resolved.Stack
import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
import Mathlib.Tactic
import Mathlib.Data.Set.Finite.List

/-!
# A compactum of dimension five covered by two sets with a product of dimension at most three

We refute the inequality `dim X ≤ dim (A × B) + 1` for decompositions of compact metrizable
spaces into two nonempty sets. The space constructed here has covering dimension at least five
(`Tower.lower`), and it is the union of nonempty sets `A` and `B` with `dim (A × B) ≤ 3`.

## The space

Start with an oriented simplex of dimension five. At each step subdivide by flags and split the six
vertices of a flag into the three largest faces and the three smallest. Replace the high triangle
by a disk attached with degree `n`, and the low triangle by a mapping cylinder of degree `n ^ 2`.
The next step uses `n ^ 2` in place of `n`. A signed Sperner count modulo `n` survives each
replacement, so every admissible labelling at every stage has a simplex with all six labels. The
space is the quotient of the coherent sequences of faces by the relation of meeting at every level.

## The decomposition

* A low cylinder of degree `m` and a high disk of degree divisible by `m` have a map of their
  product to the boundary of a product of two triangles which preserves the outer coordinates.
  It comes from an explicit map to `ℂ × ℂ` without zeros (`push_ne`). The degree of a low cylinder
  divides the degrees of the disks at all later levels.
* A staircase triangulation of the product of two triangles gives at most four pairs of vertices
  a positive weight over that boundary (`st_card`).
* Rational tests on four entries of a finite palette can all be made nonzero by a small
  perturbation of the palette, with a uniform margin (`generic`). Partitions of unity subordinate
  to the stars at a level turn the palette into a real function on the square of the space
  (`advance`). Its modulus in the first variable does not depend on the later level that is used
  for the second variable.
* The functions converge. The points lying on the low side at infinitely many of the chosen levels
  form `A` and the remaining points form `B`. The margins bound the dimension of `A × B` by three
  (`System.mixed`).

## Credits

The replacement tower, its signed counts, the lower bound for its dimension and the criterion used
in the limit are adapted from earlier work on this question by Codex under the direction of
Deklan Webster, with a new outer band in the cylinder. The ordered-list differential and prism
arguments there adapt those of `TbeOp4605`, also by Codex under the direction of Deklan Webster.
The push, the generic palettes, the charts and the assembly are by Claude Opus.

This file was written by Claude Opus (Anthropic's AI model), with parts adapted from work by Codex
(OpenAI's AI model), working under the direction of Deklan Webster.
-/

open Filter Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1670

/-! ## A push into the boundary of a product of triangles -/

section Push

/-- Twice the inner product with the three cube roots of unity. -/
noncomputable def pr : Fin 3 → ℂ → ℝ :=
  ![fun z ↦ 2 * z.re, fun z ↦ -z.re + √3 * z.im, fun z ↦ -z.re - √3 * z.im]

/-- The affine map sending the vertices of a triangle to the cube roots of unity. -/
noncomputable def emb (a : Fin 3 → ℝ) : ℂ := ⟨a 0 - (a 1 + a 2) / 2, √3 / 2 * (a 1 - a 2)⟩

private theorem pr_add (k) (z w : ℂ) : pr k (z + w) = pr k z + pr k w := by
  fin_cases k <;> simp [pr] <;> ring

private theorem pr_mul (k) (r : ℝ) (z : ℂ) : pr k (r * z) = r * pr k z := by
  fin_cases k <;> simp [pr] <;> ring

private theorem pr_zero (k) : pr k 0 = 0 := by
  fin_cases k <;> simp [pr]

private theorem sq3 : √3 * √3 = (3 : ℝ) := Real.mul_self_sqrt (by norm_num)

private theorem pr_emb (k) (a : Fin 3 → ℝ) : pr k (emb a) = 3 * a k - ∑ i, a i := by
  rw [Fin.sum_univ_three]
  fin_cases k <;> simp [pr, emb]
  · ring
  · linear_combination (a 1 - a 2) / 2 * sq3
  · linear_combination -(a 1 - a 2) / 2 * sq3

private theorem pr_sum (z : ℂ) : ∑ k, pr k z = 0 := by
  rw [Fin.sum_univ_three]
  simp [pr]
  ring

private theorem pr_le (k) (z : ℂ) : |pr k z| ≤ 2 * ‖z‖ := by
  have h := Complex.sq_norm z
  rw [Complex.normSq_apply] at h
  apply abs_le_of_sq_le_sq _ (by positivity)
  fin_cases k <;> simp only [pr, Fin.zero_eta, Fin.isValue, Matrix.cons_val_zero, Fin.mk_one,
    Matrix.cons_val_one, Fin.reduceFinMk, Matrix.cons_val]
  · nlinarith [mul_self_nonneg z.im]
  · nlinarith [mul_self_nonneg (√3 * z.re + z.im), sq3]
  · nlinarith [mul_self_nonneg (√3 * z.re - z.im), sq3]

private theorem pr_cont (k) : Continuous (pr k) := by
  fin_cases k <;> simp only [pr, Fin.zero_eta, Fin.isValue, Matrix.cons_val_zero, Fin.mk_one,
    Matrix.cons_val_one, Fin.reduceFinMk, Matrix.cons_val] <;> fun_prop

private theorem emb_cont : Continuous emb := by
  have h : emb = fun a ↦ ((a 0 - (a 1 + a 2) / 2 : ℝ) : ℂ) +
      ((√3 / 2 * (a 1 - a 2) : ℝ) : ℂ) * Complex.I := by
    funext a
    exact (Complex.mk_eq_add_mul_I _ _)
  rw [h]
  fun_prop

/-- The gauge of the triangle. -/
noncomputable def gauge (z : ℂ) : ℝ := Finset.univ.sup' Finset.univ_nonempty fun k ↦ -pr k z

private theorem gauge_ge (k) (z : ℂ) : -pr k z ≤ gauge z :=
  Finset.le_sup' (fun k ↦ -pr k z) (Finset.mem_univ k)

private theorem gauge_eq (z : ℂ) : ∃ k, gauge z = -pr k z := by
  obtain ⟨k, _, h⟩ := Finset.exists_mem_eq_sup' Finset.univ_nonempty fun k ↦ -pr k z
  exact ⟨k, h⟩

private theorem gauge_le {z : ℂ} {r : ℝ} (h : ∀ k, -pr k z ≤ r) : gauge z ≤ r :=
  Finset.sup'_le _ _ fun k _ ↦ h k

private theorem gauge_cont : Continuous gauge :=
  Continuous.finset_sup'_apply _ fun k _ ↦ (pr_cont k).neg

private theorem gauge_pos {z : ℂ} (h : z ≠ 0) : 0 < gauge z := by
  by_contra! hn
  have hk (k) : 0 ≤ pr k z := by linarith [gauge_ge k z]
  have hs := pr_sum z
  rw [Fin.sum_univ_three] at hs
  have h0 : pr 0 z = 0 := by linarith [hk 0, hk 1, hk 2]
  have h1 : pr 1 z = 0 := by linarith [hk 0, hk 1, hk 2]
  simp only [pr, Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
  apply h
  have hr : z.re = 0 := by linarith
  have h3 : √3 ≠ (0 : ℝ) := by positivity
  apply Complex.ext hr
  simpa [hr, h3] using h1

/-- Rank data on the low side: outer weights, the ring point, core weights. -/
abbrev XD := (Fin 3 → ℝ) × ℂ × (Fin 3 → ℝ)

/-- Rank data on the high side: outer weights and the ring point. -/
abbrev YD := (Fin 3 → ℝ) × ℂ

/-- Constraints on low data. -/
structure ValidX (m : ℕ) (x : XD) : Prop where
  a : ∀ k, 0 ≤ x.1 k
  c : ∀ k, 0 ≤ x.2.2 k
  one : ∑ k, x.1 k = 0 ∨ ∑ k, x.2.2 k = 0
  outer : ∑ k, x.2.2 k = 0 → emb x.1 + x.2.1 ≠ 0
  ring : ∑ k, x.2.2 k < 1 / 2 → ∑ k, x.1 k = 0 → x.2.1 ≠ 0
  core : ∑ k, x.2.2 k = 0 ∨ ∃ k, x.2.2 k = 0 ∧ ‖x.2.1‖ ^ m ≤ -pr k (x.2.1 ^ m)
  edge : ∃ k, x.1 k = 0
  small : 2 * ‖x.2.1‖ ≤ 1 - ∑ k, x.1 k - ∑ k, x.2.2 k

/-- Constraints on high data. They define a compact set. -/
structure ValidY (m : ℕ) (y : YD) : Prop where
  o : ∀ k, 0 ≤ y.1 k
  small : 2 * ‖y.2‖ ≤ 1 - ∑ k, y.1 k
  ring : ∑ k, y.1 k = 0 ∨ 1 - ∑ k, y.1 k ≤ 4 * ‖y.2‖
  edge : ∃ k, y.1 k = 0 ∧ ‖y.2‖ ^ m ≤ -pr k (y.2 ^ m)

/-- The parameter of the rotation. -/
noncomputable def tm (x : XD) (y : YD) : ℝ :=
  min 1 (2 * ∑ k, x.2.2 k) * min 1 (2 * (1 - ∑ k, y.1 k))

/-- First coordinate after rotation. -/
noncomputable def r1 (x : XD) (y : YD) : ℂ :=
  ((1 - tm x y : ℝ) : ℂ) * (emb x.1 + x.2.1) - (tm x y : ℂ) * y.2

/-- Second coordinate after rotation and the power map, corrected near the ends. -/
noncomputable def s2 (m : ℕ) (x : XD) (y : YD) : ℂ :=
  ((tm x y : ℂ) * x.2.1 + ((1 - tm x y : ℝ) : ℂ) * y.2) ^ m +
    ((max 0 (2 * tm x y - 1) : ℝ) : ℂ) * emb x.2.2 + ((max 0 (1 - 2 * tm x y) : ℝ) : ℂ) * emb y.1

/-- The push before normalization, first coordinate. -/
noncomputable def φ₁ (m : ℕ) (x : XD) (y : YD) : ℂ :=
  ((1 - tm x y : ℝ) : ℂ) * r1 x y + (tm x y : ℂ) * s2 m x y

/-- The push before normalization, second coordinate. -/
noncomputable def φ₂ (m : ℕ) (x : XD) (y : YD) : ℂ :=
  ((1 - tm x y : ℝ) : ℂ) * s2 m x y - (tm x y : ℂ) * r1 x y

private theorem rot_zero {t : ℝ} {u v : ℂ} (h : ((1 - t : ℝ) : ℂ) * u + (t : ℂ) * v = 0)
    (h' : ((1 - t : ℝ) : ℂ) * v - (t : ℂ) * u = 0) : u = 0 ∧ v = 0 := by
  have hd : (((1 - t) ^ 2 + t ^ 2 : ℝ) : ℂ) ≠ 0 := by
    norm_cast
    nlinarith [sq_nonneg (1 - t), sq_nonneg t]
  constructor <;> apply (mul_eq_zero.mp _).resolve_left hd <;> push_cast at h h' ⊢
  · linear_combination (1 - (t : ℂ)) * h - (t : ℂ) * h'
  · linear_combination (t : ℂ) * h + (1 - (t : ℂ)) * h'

private theorem emb_zero {a : Fin 3 → ℝ} (h : ∀ k, 0 ≤ a k) (hs : ∑ k, a k = 0) : emb a = 0 := by
  have h' := (Finset.sum_eq_zero_iff_of_nonneg fun k _ ↦ h k).mp hs
  apply Complex.ext <;> simp [emb, h']

private theorem push_ne {m : ℕ} {x : XD} {y : YD} (hx : ValidX m x) (hy : ValidY m y) :
    φ₁ m x y ≠ 0 ∨ φ₂ m x y ≠ 0 := by
  by_contra! hn
  obtain ⟨h₁, h₂⟩ := rot_zero hn.1 hn.2
  obtain ⟨a, N, c⟩ := x
  obtain ⟨o, M⟩ := y
  obtain ⟨xa, xc, xone, xouter, xring, xcore, xedge, xsmall⟩ := hx
  obtain ⟨yo, ysmall, yring, k, yk, ypow⟩ := hy
  simp only at xa xc xone xouter xring xcore xedge xsmall yo ysmall yring yk ypow
  unfold r1 at h₁
  unfold s2 at h₂
  have hc : 0 ≤ ∑ k, c k := Finset.sum_nonneg fun k _ ↦ xc k
  have ho : 0 ≤ ∑ k, o k := Finset.sum_nonneg fun k _ ↦ yo k
  have ho' : ∑ k, o k ≤ 1 := by linarith [norm_nonneg M]
  have ht : tm (a, N, c) (o, M) = min 1 (2 * ∑ k, c k) * min 1 (2 * (1 - ∑ k, o k)) := rfl
  set t := tm (a, N, c) (o, M)
  simp only at h₁ h₂
  have t0 : 0 ≤ min 1 (2 * ∑ k, c k) := le_min zero_le_one (by linarith)
  have t0' : 0 ≤ min 1 (2 * (1 - ∑ k, o k)) := le_min zero_le_one (by linarith)
  have t1 : min 1 (2 * ∑ k, c k) ≤ 1 := min_le_left _ _
  have t1' : min 1 (2 * (1 - ∑ k, o k)) ≤ 1 := min_le_left _ _
  have hO : -pr k (emb o) = ∑ i, o i := by rw [pr_emb, yk]; ring
  rcases (show 0 ≤ t by rw [ht]; positivity).eq_or_lt with h0 | h0
  · rw [← h0] at h₁ h₂
    simp only [sub_zero, Complex.ofReal_one, one_mul, Complex.ofReal_zero, zero_mul,
      mul_zero, zero_add, zero_sub, zero_lt_one.le, max_eq_right] at h₁ h₂
    have hcne : ∑ k, c k ≠ 0 := fun h ↦ xouter h h₁
    have hcp : 0 < ∑ k, c k := hc.lt_of_ne' hcne
    have hz : min 1 (2 * (1 - ∑ k, o k)) = 0 := by
      refine (mul_eq_zero.mp (ht.symm.trans h0.symm)).resolve_left ?_
      exact (lt_min zero_lt_one (by linarith)).ne'
    have hO1 : ∑ k, o k = 1 := by
      by_contra hne
      have : 0 < min 1 (2 * (1 - ∑ k, o k)) :=
        lt_min zero_lt_one (by linarith [lt_of_le_of_ne ho' hne])
      linarith
    have h := congrArg (pr k) h₂
    rw [show max (0 : ℝ) (-1) = 0 from max_eq_left (by norm_num)] at h
    simp only [Complex.ofReal_zero, zero_mul, add_zero] at h
    rw [pr_add, pr_zero] at h
    have := pow_nonneg (norm_nonneg M) m
    linarith
  have tt : 0 < min 1 (2 * ∑ k, c k) := by
    refine t0.lt_of_ne' fun h ↦ h0.ne' ?_
    rw [ht, h, zero_mul]
  have tt' : 0 < min 1 (2 * (1 - ∑ k, o k)) := by
    refine t0'.lt_of_ne' fun h ↦ h0.ne' ?_
    rw [ht, h, mul_zero]
  have hcp : 0 < ∑ k, c k := by linarith [lt_min_iff.mp tt]
  have hop : ∑ k, o k < 1 := by linarith [lt_min_iff.mp tt']
  have ha : emb a = 0 := emb_zero xa (xone.resolve_right hcp.ne')
  obtain ⟨j, cj, npow⟩ := xcore.resolve_left hcp.ne'
  have hK : -pr j (emb c) = ∑ i, c i := by rw [pr_emb, cj]; ring
  rw [ha, zero_add] at h₁
  have ht1 : t ≤ 1 := by rw [ht]; nlinarith
  rcases ht1.eq_or_lt with h1 | h1
  · rw [h1] at h₂
    have he : (max 0 (1 - 2 * 1 : ℝ)) = 0 := by norm_num
    have he' : (max 0 (2 * 1 - 1 : ℝ)) = 1 := by norm_num
    rw [he, he'] at h₂
    simp only [Complex.ofReal_one, one_mul, sub_self, Complex.ofReal_zero, zero_mul,
      add_zero] at h₂
    have h := congrArg (pr j) h₂
    rw [pr_add, pr_zero] at h
    have := pow_nonneg (norm_nonneg N) m
    linarith
  have hM : M ≠ 0 := by
    rintro rfl
    have hN : N = 0 := by
      rw [mul_zero, sub_zero] at h₁
      refine (mul_eq_zero.mp h₁).resolve_left ?_
      norm_cast
      linarith
    have h2 : (1 : ℝ) / 2 ≤ ∑ k, c k := by
      by_contra! hlt
      exact xring hlt (xone.resolve_right hcp.ne') hN
    have h3 : min 1 (2 * ∑ k, c k) = 1 := min_eq_left (by linarith)
    rw [h3, one_mul] at ht
    rcases yring with h | h
    · rw [h] at ht
      norm_num at ht
      linarith
    rw [norm_zero] at h
    linarith
  have hu : (0 : ℝ) < 1 - t := by linarith
  have huc : ((1 - t : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hu.ne'
  have htc : (t : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
  have hNM : N = ((t / (1 - t) : ℝ) : ℂ) * M := by
    rw [Complex.ofReal_div]
    field_simp
    linear_combination h₁
  have hMN : M = (((1 - t) / t : ℝ) : ℂ) * N := by
    rw [Complex.ofReal_div]
    field_simp
    linear_combination -h₁
  have hN : N ≠ 0 := fun h ↦ hM (by rw [hMN, h, mul_zero])
  have pos {z : ℂ} {r : ℝ} (hz : z ≠ 0) (hr : 0 < r) {j} (hj : ‖z‖ ^ m ≤ -pr j (z ^ m)) :
      0 < -pr j (((r : ℂ) * z) ^ m) := by
    rw [mul_pow, ← Complex.ofReal_pow, pr_mul, ← mul_neg]
    exact mul_pos (pow_pos hr m) ((pow_pos (norm_pos_iff.mpr hz) m).trans_le hj)
  rcases le_total t (1 / 2) with hl | hl
  · have he : (t : ℂ) * N + ((1 - t : ℝ) : ℂ) * M =
        ((t * (t / (1 - t)) + (1 - t) : ℝ) : ℂ) * M := by
      rw [Complex.ofReal_add, Complex.ofReal_mul, add_mul, mul_assoc, ← hNM]
    rw [he, max_eq_left (by linarith), max_eq_right (by linarith)] at h₂
    have h := congrArg (pr k) h₂
    simp only [Complex.ofReal_zero, zero_mul, add_zero] at h
    rw [pr_add, pr_mul, pr_zero] at h
    have hp := pos hM (r := t * (t / (1 - t)) + (1 - t)) (by positivity) ypow
    have := mul_nonneg (show (0 : ℝ) ≤ 1 - 2 * t by linarith) ho
    rw [← hO] at this
    linarith
  · have he : (t : ℂ) * N + ((1 - t : ℝ) : ℂ) * M =
        ((t + (1 - t) * ((1 - t) / t) : ℝ) : ℂ) * N := by
      rw [Complex.ofReal_add, Complex.ofReal_mul, add_mul, mul_assoc, ← hMN]
    rw [he, max_eq_left (show 1 - 2 * t ≤ 0 by linarith), max_eq_right (by linarith)] at h₂
    have h := congrArg (pr j) h₂
    simp only [Complex.ofReal_zero, zero_mul, add_zero] at h
    rw [pr_add, pr_mul, pr_zero] at h
    have hp := pos hN (r := t + (1 - t) * ((1 - t) / t)) (by positivity) npow
    have := mul_nonneg (show (0 : ℝ) ≤ 2 * t - 1 by linarith) hc
    rw [← hK] at this
    linarith

/-- The common gauge. -/
noncomputable def gg (m : ℕ) (x : XD) (y : YD) : ℝ := max (gauge (φ₁ m x y)) (gauge (φ₂ m x y))

/-- Barycentric coordinates in the first triangle. -/
noncomputable def pp (m : ℕ) (x : XD) (y : YD) (k : Fin 3) : ℝ :=
  (1 + pr k (φ₁ m x y) / gg m x y) / 3

/-- Barycentric coordinates in the second triangle. -/
noncomputable def qq (m : ℕ) (x : XD) (y : YD) (k : Fin 3) : ℝ :=
  (1 + pr k (φ₂ m x y) / gg m x y) / 3

private theorem gg_pos {m : ℕ} {x : XD} {y : YD} (hx : ValidX m x) (hy : ValidY m y) :
    0 < gg m x y :=
  lt_max_iff.mpr ((push_ne hx hy).imp gauge_pos gauge_pos)

private theorem bary {z : ℂ} {g : ℝ} (hg : 0 < g) (h : gauge z ≤ g) :
    (∀ k, 0 ≤ (1 + pr k z / g) / 3) ∧ ∑ k, (1 + pr k z / g) / 3 = 1 := by
  constructor
  · intro k
    have := (div_le_one hg).mpr ((gauge_ge k z).trans h)
    rw [neg_div] at this
    linarith
  rw [← Finset.sum_div, Finset.sum_add_distrib, ← Finset.sum_div, pr_sum]
  simp

private theorem push_mem {m : ℕ} {x : XD} {y : YD} (hx : ValidX m x) (hy : ValidY m y) :
    (∀ k, 0 ≤ pp m x y k) ∧ ∑ k, pp m x y k = 1 ∧ (∀ k, 0 ≤ qq m x y k) ∧
      ∑ k, qq m x y k = 1 ∧ ((∃ k, pp m x y k = 0) ∨ ∃ k, qq m x y k = 0) := by
  have hg := gg_pos hx hy
  have h₁ := bary hg (le_max_left (gauge (φ₁ m x y)) _)
  have h₂ := bary hg (le_max_right _ (gauge (φ₂ m x y)))
  refine ⟨h₁.1, h₁.2, h₂.1, h₂.2, ?_⟩
  have hz {z : ℂ} (h : gg m x y = gauge z) : ∃ k, (1 + pr k z / gg m x y) / 3 = 0 := by
    obtain ⟨k, hk⟩ := gauge_eq z
    refine ⟨k, ?_⟩
    rw [show pr k z = -gg m x y by linarith, neg_div, div_self hg.ne']
    norm_num
  exact (max_choice (gauge (φ₁ m x y)) (gauge (φ₂ m x y))).imp hz hz

private theorem gauge_emb {a : Fin 3 → ℝ} (h : ∀ k, 0 ≤ a k) (hs : ∑ k, a k = 1)
    (he : ∃ k, a k = 0) : gauge (emb a) = 1 := by
  apply le_antisymm
  · refine gauge_le fun k ↦ ?_
    rw [pr_emb, hs]
    linarith [h k]
  obtain ⟨k, hk⟩ := he
  have := gauge_ge k (emb a)
  rw [pr_emb, hs, hk] at this
  linarith

private theorem gauge_mix {a : Fin 3 → ℝ} (h : ∀ k, 0 ≤ a k) {z : ℂ}
    (hz : 2 * ‖z‖ ≤ 1 - ∑ k, a k) : gauge (emb a + z) ≤ 1 := by
  refine gauge_le fun k ↦ ?_
  rw [pr_add, pr_emb]
  linarith [h k, (abs_le.mp (pr_le k z)).1]

private theorem push_left {m : ℕ} (hm : m ≠ 0) {x : XD} {y : YD} (hx : ValidX m x)
    (hy : ValidY m y) (h : ∑ k, x.1 k = 1) (k) : pp m x y k = x.1 k := by
  have hc : ∑ k, x.2.2 k = 0 := hx.one.resolve_left (by rw [h]; exact one_ne_zero)
  have hN : x.2.1 = 0 := by
    have := hx.small
    rw [h, hc] at this
    exact norm_le_zero_iff.mp (by linarith)
  have ht : tm x y = 0 := by simp [tm, hc]
  have h₁ : φ₁ m x y = emb x.1 := by simp [φ₁, r1, ht, hN]
  have h₂ : φ₂ m x y = emb y.1 + y.2 ^ m := by
    simp [φ₂, s2, ht, add_comm]
  have hM : ‖y.2‖ ≤ 1 := by
    linarith [hy.small, Finset.sum_nonneg fun k (_ : k ∈ Finset.univ) ↦ hy.o k]
  have hg : gg m x y = 1 := by
    unfold gg
    rw [h₁, h₂, gauge_emb hx.a h hx.edge, max_eq_left]
    apply gauge_mix hy.o
    rw [norm_pow]
    linarith [hy.small, pow_le_of_le_one (norm_nonneg _) hM hm]
  rw [pp, hg, h₁, pr_emb, h]
  ring

private theorem push_right {m : ℕ} {x : XD} {y : YD} (hx : ValidX m x)
    (hy : ValidY m y) (h : ∑ k, y.1 k = 1) (k) (hm : m ≠ 0) : qq m x y k = y.1 k := by
  have hN : y.2 = 0 := by
    have := hy.small
    rw [h] at this
    exact norm_le_zero_iff.mp (by linarith)
  have ht : tm x y = 0 := by simp [tm, h]
  have h₁ : φ₁ m x y = emb x.1 + x.2.1 := by simp [φ₁, r1, ht]
  have h₂ : φ₂ m x y = emb y.1 := by
    simp [φ₂, s2, ht, hN, hm]
  have hg : gg m x y = 1 := by
    unfold gg
    rw [h₁, h₂, gauge_emb hy.o h (hy.edge.imp fun _ h ↦ h.1), max_eq_right]
    apply gauge_mix hx.a
    linarith [hx.small, Finset.sum_nonneg fun k (_ : k ∈ Finset.univ) ↦ hx.c k]
  rw [qq, hg, h₂, pr_emb, h]
  ring

private theorem tm_cont : Continuous fun z : XD × YD ↦ tm z.1 z.2 := by
  unfold tm
  fun_prop

private theorem φ_cont (m : ℕ) : Continuous (fun z : XD × YD ↦ φ₁ m z.1 z.2) ∧
    Continuous (fun z : XD × YD ↦ φ₂ m z.1 z.2) := by
  have ht := tm_cont
  have h1 : Continuous fun z : XD × YD ↦ emb z.1.1 := emb_cont.comp (by fun_prop)
  have h2 : Continuous fun z : XD × YD ↦ emb z.1.2.2 := emb_cont.comp (by fun_prop)
  have h3 : Continuous fun z : XD × YD ↦ emb z.2.1 := emb_cont.comp (by fun_prop)
  unfold φ₁ φ₂ r1 s2
  constructor <;> fun_prop

private theorem pp_cont (m : ℕ) (k) :
    ContinuousOn (fun z : XD × YD ↦ pp m z.1 z.2 k) {z | ValidX m z.1 ∧ ValidY m z.2} := by
  obtain ⟨h₁, h₂⟩ := φ_cont m
  have hg : Continuous fun z : XD × YD ↦ gg m z.1 z.2 :=
    (gauge_cont.comp h₁).max (gauge_cont.comp h₂)
  unfold pp
  exact ContinuousOn.div_const (continuousOn_const.add (((pr_cont k).comp h₁).continuousOn.div
    hg.continuousOn fun (z : XD × YD) (hz : ValidX m z.1 ∧ ValidY m z.2) ↦
      (gg_pos hz.1 hz.2).ne')) _

private theorem qq_cont (m : ℕ) (k) :
    ContinuousOn (fun z : XD × YD ↦ qq m z.1 z.2 k) {z | ValidX m z.1 ∧ ValidY m z.2} := by
  obtain ⟨h₁, h₂⟩ := φ_cont m
  have hg : Continuous fun z : XD × YD ↦ gg m z.1 z.2 :=
    (gauge_cont.comp h₁).max (gauge_cont.comp h₂)
  unfold qq
  exact ContinuousOn.div_const (continuousOn_const.add (((pr_cont k).comp h₂).continuousOn.div
    hg.continuousOn fun (z : XD × YD) (hz : ValidX m z.1 ∧ ValidY m z.2) ↦
      (gg_pos hz.1 hz.2).ne')) _

private theorem validY_compact (m : ℕ) : IsCompact {y : YD | ValidY m y} := by
  have hs : Continuous fun y : YD ↦ ∑ k, y.1 k := by fun_prop
  have hc : IsClosed {y : YD | ValidY m y} := by
    have he : {y : YD | ValidY m y} = {y | ∀ k, 0 ≤ y.1 k} ∩ {y | 2 * ‖y.2‖ ≤ 1 - ∑ k, y.1 k} ∩
        ({y | ∑ k, y.1 k = 0} ∪ {y | 1 - ∑ k, y.1 k ≤ 4 * ‖y.2‖}) ∩
        ⋃ k, ({y | y.1 k = 0} ∩ {y | ‖y.2‖ ^ m ≤ -pr k (y.2 ^ m)}) := by
      ext y
      simp only [mem_inter_iff, mem_union, mem_iUnion, mem_ofPred_eq]
      exact ⟨fun h ↦ ⟨⟨⟨h.o, h.small⟩, h.ring⟩, h.edge⟩,
        fun h ↦ ⟨h.1.1.1, h.1.1.2, h.1.2, h.2⟩⟩
    rw [he]
    refine ((IsClosed.inter ?_ (isClosed_le (by fun_prop) (by fun_prop))).inter
      ((isClosed_eq hs continuous_const).union (isClosed_le (by fun_prop) (by fun_prop)))).inter
      (isClosed_iUnion_of_finite fun k ↦ (isClosed_eq (by fun_prop) continuous_const).inter
        (isClosed_le (by fun_prop) ((pr_cont k).comp (by fun_prop)).neg))
    simp only [ofPred_forall]
    exact isClosed_iInter fun k ↦ isClosed_le continuous_const (by fun_prop)
  refine (((isCompact_univ_pi fun _ : Fin 3 ↦ isCompact_Icc (a := (0 : ℝ)) (b := 1)).prod
    (isCompact_closedBall (0 : ℂ) 1))).of_isClosed_subset hc fun y hy ↦ ?_
  have h1 (k) : y.1 k ≤ ∑ k, y.1 k :=
    Finset.single_le_sum (fun k _ ↦ hy.o k) (Finset.mem_univ k)
  have h2 := hy.small
  have h3 : 0 ≤ ∑ k, y.1 k := Finset.sum_nonneg fun k _ ↦ hy.o k
  refine ⟨fun k _ ↦ ⟨hy.o k, ?_⟩, ?_⟩
  · linarith [h1 k, norm_nonneg y.2]
  · rw [mem_closedBall_zero_iff]
    linarith

/-! ### The staircase triangulation -/

/-- Left end of the interval of a rank. -/
noncomputable def lo (p : Fin 3 → ℝ) : Fin 3 → ℝ := ![0, p 0, p 0 + p 1]

/-- The length of the intersection of two intervals, written with a clamp. -/
noncomputable def st (p q : Fin 3 → ℝ) (k l : Fin 3) : ℝ :=
  max (lo p k) (min (lo p k + p k) (lo q l + q l)) - max (lo p k) (min (lo p k + p k) (lo q l))

private theorem st_nonneg {p q : Fin 3 → ℝ} (hq : ∀ k, 0 ≤ q k) (k l) : 0 ≤ st p q k l := by
  unfold st
  rw [sub_nonneg]
  exact max_le_max le_rfl (min_le_min le_rfl (by linarith [hq l]))

private theorem st_sum {p q : Fin 3 → ℝ} (hp : ∀ k, 0 ≤ p k) (hp' : ∑ k, p k = 1)
    (hq' : ∑ k, q k = 1) : ∑ k, ∑ l, st p q k l = 1 := by
  have h (k) : ∑ l, st p q k l = p k := by
    rw [Fin.sum_univ_three] at hp' hq' ⊢
    have h1 : 0 ≤ lo p k := by
      fin_cases k <;> simp [lo] <;> linarith [hp 0, hp 1]
    have h2 : lo p k + p k ≤ 1 := by
      fin_cases k <;> simp [lo] <;> linarith [hp 0, hp 1, hp 2]
    have he : st p q k 0 + st p q k 1 + st p q k 2 = max (lo p k) (min (lo p k + p k) 1) -
        max (lo p k) (min (lo p k + p k) 0) := by
      rw [← hq']
      simp only [st, show lo q 0 = 0 from rfl, show lo q 1 = q 0 from rfl,
        show lo q 2 = q 0 + q 1 from rfl, zero_add]
      ring
    rw [he, min_eq_left h2, min_eq_right (by linarith [hp k]), max_eq_left h1,
      max_eq_right (by linarith [hp k])]
    ring
  simp only [h, hp']

private theorem st_supp {p q : Fin 3 → ℝ} (hp : ∀ k, 0 ≤ p k) (hq : ∀ k, 0 ≤ q k) {k l}
    (h : st p q k l ≠ 0) : p k ≠ 0 ∧ q l ≠ 0 ∧ lo p k < lo q l + q l ∧ lo q l < lo p k + p k := by
  have hp := hp k
  have hq := hq l
  refine ⟨fun h0 ↦ h ?_, fun h0 ↦ h ?_, ?_, ?_⟩
  · unfold st
    rw [h0, add_zero, max_eq_left (min_le_left _ _), max_eq_left (min_le_left _ _), sub_self]
  · unfold st
    rw [h0, add_zero, sub_self]
  · by_contra! hc
    apply h
    unfold st
    rw [max_eq_left ((min_le_right _ _).trans hc),
      max_eq_left ((min_le_right _ _).trans (by linarith)), sub_self]
  · by_contra! hc
    apply h
    unfold st
    rw [min_eq_left (by linarith), min_eq_left hc, sub_self]

private theorem lo_mono {p : Fin 3 → ℝ} (hp : ∀ k, 0 ≤ p k) {k k' : Fin 3} (h : k < k') :
    lo p k + p k ≤ lo p k' := by
  revert h
  fin_cases k <;> fin_cases k' <;> simp [lo]
  linarith [hp 0, hp 1, hp 2]

private theorem chain_card : ∀ J : Finset (Fin 3 × Fin 3),
    (∀ i ∈ J, ∀ j ∈ J, i.1 < j.1 → i.2 ≤ j.2) →
    ((∃ k, ∀ i ∈ J, i.1 ≠ k) ∨ ∃ k, ∀ i ∈ J, i.2 ≠ k) → J.card ≤ 4 := by
  decide +kernel

private theorem st_card {p q : Fin 3 → ℝ} (hp : ∀ k, 0 ≤ p k) (hq : ∀ k, 0 ≤ q k)
    (h : (∃ k, p k = 0) ∨ ∃ k, q k = 0) :
    ∃ J : Finset (Fin 3 × Fin 3), J.card = 4 ∧ ∀ k l, st p q k l ≠ 0 → (k, l) ∈ J := by
  classical
  let J : Finset (Fin 3 × Fin 3) := {i | st p q i.1 i.2 ≠ 0}
  have hm (i) : i ∈ J ↔ st p q i.1 i.2 ≠ 0 := by simp [J]
  have hJ : J.card ≤ 4 := by
    apply chain_card
    · intro i hi j hj hij
      by_contra! hl
      have h₁ := st_supp hp hq ((hm i).mp hi)
      have h₂ := st_supp hp hq ((hm j).mp hj)
      linarith [lo_mono hp hij, lo_mono hq hl, h₁.2.2.2, h₂.2.2.1]
    exact h.imp (fun ⟨k, hk⟩ ↦ ⟨k, fun i hi he ↦ (st_supp hp hq ((hm i).mp hi)).1 (he ▸ hk)⟩)
      (fun ⟨k, hk⟩ ↦ ⟨k, fun i hi he ↦ (st_supp hp hq ((hm i).mp hi)).2.1 (he ▸ hk)⟩)
  obtain ⟨J', h₁, h₂⟩ := Finset.exists_superset_card_eq hJ (by simp)
  exact ⟨J', h₂, fun k l hkl ↦ h₁ ((hm (k, l)).mpr hkl)⟩

private theorem st_cont (k l) :
    Continuous fun z : (Fin 3 → ℝ) × (Fin 3 → ℝ) ↦ st z.1 z.2 k l := by
  have h (k) : Continuous fun p : Fin 3 → ℝ ↦ lo p k := by
    fin_cases k
    · exact continuous_const
    · exact continuous_apply 0
    exact (continuous_apply 0).add (continuous_apply 1)
  have h1 := (h k).comp (continuous_fst (X := Fin 3 → ℝ) (Y := Fin 3 → ℝ))
  have h2 := (h l).comp (continuous_snd (X := Fin 3 → ℝ) (Y := Fin 3 → ℝ))
  simp only [Function.comp_def] at h1 h2
  unfold st
  fun_prop

end Push

/-! ## Generic palettes -/

section Generic

variable {P : Type} [Finite P]

/-- The matrix of a rational test on four palette entries. -/
def tab (C : P → ℕ → ℝ) (c : (Fin 4 → ℕ) × (Fin 4 → ℚ)) (e : Fin 4 → P) :
    Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun s r ↦ C (e s) (c.1 r) - c.2 r

omit [Finite P] in
private theorem tab_cont (c : (Fin 4 → ℕ) × (Fin 4 → ℚ)) (e : Fin 4 → P) :
    Continuous fun C : P → ℕ → ℝ ↦ (tab C c e).det := by
  apply Continuous.matrix_det
  refine continuous_matrix fun s r ↦ ?_
  exact ((continuous_apply_apply (e s) (c.1 r)).sub continuous_const)

omit [Finite P] in
private theorem tab_dense {c : (Fin 4 → ℕ) × (Fin 4 → ℚ)} (hc : Function.Injective c.1)
    {e : Fin 4 → P} (he : Function.Injective e) :
    Dense {C : P → ℕ → ℝ | (tab C c e).det ≠ 0} := by
  classical
  intro C
  let D : P → ℕ → ℝ := fun p u ↦ if ∃ s, p = e s ∧ u = c.1 s then 1 else 0
  have hD (s r) : D (e s) (c.1 r) = (1 : Matrix (Fin 4) (Fin 4) ℝ) s r := by
    unfold D
    by_cases h : s = r
    · subst h
      rw [ite_eq_left ⟨s, rfl, rfl⟩, Matrix.one_apply_eq]
    rw [Matrix.one_apply_ne h, ite_eq_right]
    rintro ⟨t, h₁, h₂⟩
    exact h ((he h₁).trans (hc h₂).symm)
  have ht (τ : ℝ) : tab (C + τ • D) c e = Matrix.scalar _ τ - -tab C c e := by
    ext s r
    have h := hD s r
    simp only [tab, Matrix.of_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, h,
      Matrix.sub_apply, Matrix.neg_apply, Matrix.scalar_apply, Matrix.one_apply,
      Matrix.diagonal_apply]
    split <;> ring
  have hl : Tendsto (fun τ : ℝ ↦ C + τ • D) (𝓝[≠] 0) (𝓝 C) := by
    have : Continuous fun τ : ℝ ↦ C + τ • D := by fun_prop
    have h := this.tendsto 0
    rw [zero_smul, add_zero] at h
    exact h.mono_left nhdsWithin_le_nhds
  refine mem_closure_of_tendsto hl ?_
  have hp := (-tab C c e).charpoly_monic.ne_zero
  have hf := Polynomial.finite_setOfPred_isRoot hp
  have hn : ({x | Polynomial.IsRoot (-tab C c e).charpoly x} \ {0})ᶜ ∈ 𝓝 (0 : ℝ) :=
    (hf.subset sdiff_subset).isClosed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl
  filter_upwards [mem_nhdsWithin_of_mem_nhds hn, self_mem_nhdsWithin] with τ h₁ h₂
  rw [ht, ← Matrix.eval_charpoly]
  exact fun h ↦ h₁ ⟨h, h₂⟩

private theorem dense_finite {Y ι : Type} [TopologicalSpace Y] {O : ι → Set Y} {s : Set ι}
    (hs : s.Finite) (ho : ∀ i ∈ s, IsOpen (O i)) (hd : ∀ i ∈ s, Dense (O i)) :
    Dense (⋂ i ∈ s, O i) := by
  induction s, hs using Set.Finite.induction_on with
  | empty => simp
  | @insert a s _ hs ih =>
    rw [biInter_insert]
    exact (hd a (mem_insert _ _)).inter_of_isOpen_left
      (ih (fun i hi ↦ ho i (mem_insert_of_mem _ hi)) fun i hi ↦ hd i (mem_insert_of_mem _ hi))
      (ho a (mem_insert _ _))

omit [Finite P] in
private theorem tab_margin {C : P → ℕ → ℝ} {c : (Fin 4 → ℕ) × (Fin 4 → ℚ)} {e : Fin 4 → P}
    (h : (tab C c e).det ≠ 0) : ∃ η : ℝ, 0 < η ∧ ∀ w : Fin 4 → ℝ, (∀ s, 0 ≤ w s) →
      ∑ s, w s = 1 → ∃ r, η < |∑ s, w s * C (e s) (c.1 r) - c.2 r| := by
  let v (w : Fin 4 → ℝ) : Fin 4 → ℝ := fun r ↦ ∑ s, w s * C (e s) (c.1 r) - c.2 r
  have hv : Continuous v := by unfold v; fun_prop
  let K : Set (Fin 4 → ℝ) := {w | (∀ s, 0 ≤ w s) ∧ ∑ s, w s = 1}
  have hK : IsCompact K := by
    have h₁ : IsClosed {w : Fin 4 → ℝ | ∀ s, 0 ≤ w s} := by
      simp only [ofPred_forall]
      exact isClosed_iInter fun s ↦ isClosed_le continuous_const (continuous_apply s)
    have h₂ : IsClosed {w : Fin 4 → ℝ | ∑ s, w s = 1} := isClosed_eq (by fun_prop) continuous_const
    refine (isCompact_univ_pi fun _ : Fin 4 ↦
      isCompact_Icc (a := (0 : ℝ)) (b := 1)).of_isClosed_subset (h₁.inter h₂) fun w hw s _ ↦ ?_
    exact ⟨hw.1 s, hw.2 ▸ Finset.single_le_sum (fun i _ ↦ hw.1 i) (Finset.mem_univ s)⟩
  obtain ⟨w₀, h₀, hm⟩ := hK.exists_isMinOn
    ⟨Pi.single 0 1, fun s ↦ by by_cases h : s = 0 <;> simp [h], by simp⟩
    hv.norm.continuousOn
  have hp : 0 < ‖v w₀‖ := by
    rw [norm_pos_iff]
    intro hz
    have h' : Matrix.vecMul w₀ (tab C c e) = 0 := by
      ext r
      have hr := congrFun hz r
      simp only [v, Pi.zero_apply] at hr
      simp only [Matrix.vecMul, dotProduct, tab, Matrix.of_apply, mul_sub,
        Finset.sum_sub_distrib, ← Finset.sum_mul, h₀.2, one_mul, hr, Pi.zero_apply]
    have hw := Matrix.eq_zero_of_vecMul_eq_zero h h'
    have := h₀.2
    simp [hw] at this
  refine ⟨‖v w₀‖ / 2, by positivity, fun w hw hs ↦ ?_⟩
  by_contra! hn
  have h₁ : ‖v w‖ ≤ ‖v w₀‖ / 2 := (pi_norm_le_iff_of_nonneg (by positivity)).mpr hn
  have h₂ : ‖v w₀‖ ≤ ‖v w‖ := hm ⟨hw, hs⟩
  linarith

private theorem generic (c₀ : P → ℕ → ℝ) (F : Finset ℕ) {δ : ℝ} (hδ : 0 < δ)
    (Q : Finset ((Fin 4 → ℕ) × (Fin 4 → ℚ))) (hQ : ∀ c ∈ Q, Function.Injective c.1) :
    ∃ C : P → ℕ → ℝ, (∀ p, ∀ u ∈ F, |C p u - c₀ p u| ≤ δ) ∧ ∃ η : ℝ, 0 < η ∧
      ∀ c ∈ Q, ∀ e : Fin 4 → P, Function.Injective e → ∀ w : Fin 4 → ℝ, (∀ s, 0 ≤ w s) →
        ∑ s, w s = 1 → ∃ r, η < |∑ s, w s * C (e s) (c.1 r) - c.2 r| := by
  let I : Set (((Fin 4 → ℕ) × (Fin 4 → ℚ)) × (Fin 4 → P)) :=
    {i | i.1 ∈ Q ∧ Function.Injective i.2}
  have hI : I.Finite := by
    refine (Q.finite_toSet.prod (Set.finite_univ (α := Fin 4 → P))).subset fun i hi ↦ ?_
    exact ⟨hi.1, trivial⟩
  let O (i : ((Fin 4 → ℕ) × (Fin 4 → ℚ)) × (Fin 4 → P)) : Set (P → ℕ → ℝ) :=
    {C | (tab C i.1 i.2).det ≠ 0}
  have hO (i) : IsOpen (O i) := isOpen_ne_fun (tab_cont i.1 i.2) continuous_const
  have hd : Dense (⋂ i ∈ I, O i) := dense_finite hI (fun i _ ↦ hO i)
    fun i hi ↦ tab_dense (hQ _ hi.1) hi.2
  have ho : IsOpen {C : P → ℕ → ℝ | ∀ p, ∀ u ∈ F, |C p u - c₀ p u| < δ} := by
    simp only [ofPred_forall]
    refine isOpen_iInter_of_finite fun p ↦ isOpen_biInter_finset fun u _ ↦ ?_
    exact isOpen_lt ((continuous_apply_apply p u).sub continuous_const).abs continuous_const
  obtain ⟨C, h₁, h₂⟩ := hd.inter_open_nonempty _ ho
    ⟨c₀, fun p u _ ↦ by rw [sub_self, abs_zero]; exact hδ⟩
  refine ⟨C, fun p u hu ↦ (h₁ p u hu).le, ?_⟩
  have : Finite I := hI
  choose η hη hη' using fun i : I ↦ tab_margin (C := C) (c := i.val.1) (e := i.val.2)
    (mem_iInter₂.mp h₂ i.val i.property)
  obtain ⟨ρ, hρ, hρ'⟩ : ∃ ρ : ℝ, 0 < ρ ∧ ∀ i, ρ ≤ η i := by
    cases isEmpty_or_nonempty I with
    | inl h => exact ⟨1, one_pos, fun i ↦ h.elim i⟩
    | inr h =>
      obtain ⟨i, hi⟩ := Finite.exists_min η
      exact ⟨η i, hη i, hi⟩
  refine ⟨ρ, hρ, fun c hc e he w hw hs ↦ ?_⟩
  obtain ⟨r, hr⟩ := hη' ⟨(c, e), hc, he⟩ w hw hs
  exact ⟨r, (hρ' _).trans_lt hr⟩

end Generic

/-! ## Positions on the ring -/

section Ring

/-- A position on the unit circle, one third of a turn being divided into m parts. -/
noncomputable def rt (m s : ℕ) : ℂ := Complex.exp ((2 * Real.pi * s / (3 * m) : ℝ) * Complex.I)

/-- The rank missing from the edge starting at a given position. -/
def thd (s : ℕ) : Fin 3 := ⟨(s + 2) % 3, Nat.mod_lt _ (by norm_num)⟩

private theorem dir (s : ℕ) (ζ : ℂ) :
    -pr (thd s) (Complex.exp ((2 * Real.pi * (s + 1 / 2) / 3 : ℝ) * Complex.I) * ζ) =
      2 * ζ.re := by
  obtain ⟨q, r, hr, rfl⟩ : ∃ q r, r < 3 ∧ s = r + 3 * q :=
    ⟨s / 3, s % 3, Nat.mod_lt _ (by norm_num), by omega⟩
  have ha : 2 * Real.pi * ((r + 3 * q : ℕ) + 1 / 2) / 3 =
      Real.pi * (2 * r + 1) / 3 + q * (2 * Real.pi) := by
    push_cast
    ring
  have ht : thd (r + 3 * q) = thd r := Fin.ext (by simp only [thd]; omega)
  rw [ha, ht, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
    Real.cos_add_nat_mul_two_pi, Real.sin_add_nat_mul_two_pi]
  have h3 := sq3
  interval_cases r
  · have e : Real.pi * (2 * (0 : ℕ) + 1) / 3 = Real.pi / 3 := by push_cast; ring
    rw [e, Real.cos_pi_div_three, Real.sin_pi_div_three]
    change -(pr 2 _) = _
    simp [pr]
    linear_combination (-ζ.re / 2) * -h3
  · have e : Real.pi * (2 * (1 : ℕ) + 1) / 3 = Real.pi := by push_cast; ring
    rw [e, Real.cos_pi, Real.sin_pi]
    change -(pr 0 _) = _
    simp [pr]
  · have e : Real.pi * (2 * (2 : ℕ) + 1) / 3 = 2 * Real.pi - Real.pi / 3 := by push_cast; ring
    rw [e, Real.cos_two_pi_sub, Real.sin_two_pi_sub, Real.cos_pi_div_three,
      Real.sin_pi_div_three]
    change -(pr 1 _) = _
    simp [pr]
    linear_combination (ζ.re / 2) * h3

variable {m : ℕ}

private theorem delta (hm : m ≠ 0) : 0 < Real.pi / (3 * m) ∧ Real.pi / (3 * m) ≤ Real.pi / 3 := by
  have h : (1 : ℝ) ≤ m := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hm
  have := Real.pi_pos
  constructor
  · positivity
  · gcongr
    linarith

private theorem cos_half {θ : ℝ} (h : |θ| ≤ Real.pi / 3) : 1 / 2 ≤ Real.cos θ := by
  rw [← Real.cos_abs, ← Real.cos_pi_div_three]
  exact Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith [Real.pi_pos]) h

/-- Coordinates of a point on an edge of the ring with respect to its midpoint. -/
private theorem edge_eq (hm : m ≠ 0) (s : ℕ) (b c : ℝ) :
    b * rt m s + c * rt m (s + 1) =
      Complex.exp ((2 * Real.pi * (s + 1 / 2) / (3 * m) : ℝ) * Complex.I) *
        (⟨(b + c) * Real.cos (Real.pi / (3 * m)), (c - b) * Real.sin (Real.pi / (3 * m))⟩ : ℂ) := by
  have hm' : (m : ℝ) ≠ 0 := by exact_mod_cast hm
  set δ := Real.pi / (3 * m)
  set ψ := 2 * Real.pi * (s + 1 / 2) / (3 * m)
  have e₁ : 2 * Real.pi * s / (3 * m) = ψ - δ := by simp only [ψ, δ]; field_simp; ring
  have e₂ : 2 * Real.pi * (s + 1 : ℕ) / (3 * m) = ψ + δ := by
    push_cast
    simp only [ψ, δ]
    field_simp
    ring
  have hv : (⟨(b + c) * Real.cos δ, (c - b) * Real.sin δ⟩ : ℂ) =
      b * Complex.exp ((-δ : ℝ) * Complex.I) + c * Complex.exp ((δ : ℝ) * Complex.I) := by
    rw [Complex.exp_mul_I, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
      ← Complex.ofReal_cos, ← Complex.ofReal_sin, Real.cos_neg, Real.sin_neg]
    apply Complex.ext <;> simp [-Complex.ofReal_cos, -Complex.ofReal_sin] <;> ring
  rw [hv, rt, rt, e₁, e₂, mul_add, mul_left_comm, mul_left_comm _ (c : ℂ), ← Complex.exp_add,
    ← Complex.exp_add]
  congr 4 <;> push_cast <;> ring

private theorem ring_norm (hm : m ≠ 0) (s : ℕ) {b c : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c) :
    (b + c) / 2 ≤ ‖b * rt m s + c * rt m (s + 1)‖ ∧
      ‖b * rt m s + c * rt m (s + 1)‖ ≤ b + c := by
  constructor
  · rw [edge_eq hm, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul]
    refine le_trans ?_ (Complex.re_le_norm _)
    have := delta hm
    have h := cos_half (abs_le.mpr ⟨by linarith [this.1, Real.pi_pos], this.2⟩)
    change _ ≤ (b + c) * Real.cos _
    nlinarith
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul, norm_mul, rt, rt, Complex.norm_exp_ofReal_mul_I, Complex.norm_exp_ofReal_mul_I,
    Complex.norm_real, Complex.norm_real, Real.norm_of_nonneg hb, Real.norm_of_nonneg hc,
    mul_one, mul_one]

private theorem ring_pow (hm : m ≠ 0) (s : ℕ) {b c : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c) :
    ‖b * rt m s + c * rt m (s + 1)‖ ^ m ≤
      -pr (thd s) ((b * rt m s + c * rt m (s + 1)) ^ m) := by
  have hm' : (m : ℝ) ≠ 0 := by exact_mod_cast hm
  obtain ⟨d₀, d₁⟩ := delta hm
  rw [edge_eq hm, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul, mul_pow,
    ← Complex.exp_natCast_mul]
  set v : ℂ := ⟨(b + c) * Real.cos (Real.pi / (3 * m)), (c - b) * Real.sin (Real.pi / (3 * m))⟩
    with hv
  have ha : (m : ℂ) * ((2 * Real.pi * (s + 1 / 2) / (3 * m) : ℝ) * Complex.I) =
      (2 * Real.pi * (s + 1 / 2) / 3 : ℝ) * Complex.I := by
    rw [← mul_assoc, ← Complex.ofReal_natCast, ← Complex.ofReal_mul]
    congr 2
    field_simp
  rw [ha, dir]
  set δ := Real.pi / (3 * m)
  have hcos : 0 < Real.cos δ := by
    have := cos_half (θ := δ) (abs_le.mpr ⟨by linarith [Real.pi_pos], d₁⟩)
    linarith
  have hsin : 0 ≤ Real.sin δ :=
    Real.sin_nonneg_of_nonneg_of_le_pi d₀.le (by linarith [Real.pi_pos])
  have hre : 0 ≤ v.re := mul_nonneg (add_nonneg hb hc) hcos.le
  have harg : |Complex.arg v| ≤ δ := by
    rw [Complex.arg_of_re_nonneg hre]
    have hx : |v.im / ‖v‖| ≤ Real.sin δ := by
      by_cases h0 : v = 0
      · simpa [h0] using hsin
      have hn : 0 < ‖v‖ := norm_pos_iff.mpr h0
      rw [abs_div, abs_norm, div_le_iff₀ hn]
      apply abs_le_of_sq_le_sq _ (by positivity)
      have h1 := Complex.sq_norm v
      rw [Complex.normSq_apply] at h1
      rw [mul_pow (Real.sin δ) ‖v‖, h1]
      have h2 := Real.sin_sq_add_cos_sq δ
      have h3 : v.im ^ 2 * Real.cos δ ^ 2 ≤ Real.sin δ ^ 2 * v.re ^ 2 := by
        have : (c - b) ^ 2 ≤ (b + c) ^ 2 := by nlinarith [mul_nonneg hb hc]
        have hk : 0 ≤ Real.sin δ ^ 2 * Real.cos δ ^ 2 := by positivity
        simp only [hv]
        nlinarith [mul_le_mul_of_nonneg_right this hk]
      nlinarith
    rw [abs_le] at hx ⊢
    have hd : Real.arcsin (Real.sin δ) = δ :=
      Real.arcsin_sin (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
    constructor
    · rw [← hd, ← Real.arcsin_neg]
      exact Real.monotone_arcsin hx.1
    · rw [← hd]
      exact Real.monotone_arcsin (hd.symm ▸ hx.2)
  have hpow : (v ^ m).re = ‖v‖ ^ m * Real.cos (m * Complex.arg v) := by
    conv_lhs => rw [← Complex.norm_mul_exp_arg_mul_I v, mul_pow, ← Complex.exp_natCast_mul,
      ← mul_assoc, ← Complex.ofReal_natCast, ← Complex.ofReal_mul, ← Complex.ofReal_pow,
      Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re]
  rw [hpow]
  have h := cos_half (θ := m * Complex.arg v) (by
    rw [abs_mul, Nat.abs_cast]
    calc (m : ℝ) * |Complex.arg v| ≤ m * δ := by gcongr
      _ = _ := by simp only [δ]; field_simp)
  nlinarith [pow_nonneg (norm_nonneg v) m]

private theorem ring_side (hm : m ≠ 0) {s e : ℕ} (h : e * m ≤ s) (h' : s ≤ (e + 1) * m) :
    1 ≤ -pr (thd e) (rt m s) := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast Nat.pos_of_ne_zero hm
  have he : rt m s = Complex.exp ((2 * Real.pi * (e + 1 / 2) / 3 : ℝ) * Complex.I) *
      Complex.exp ((2 * Real.pi * s / (3 * m) - 2 * Real.pi * (e + 1 / 2) / 3 : ℝ) *
        Complex.I) := by
    rw [rt, ← Complex.exp_add]
    congr 1
    push_cast
    ring
  rw [he, dir, Complex.exp_ofReal_mul_I_re]
  have h₁ : (e : ℝ) ≤ s / m := (le_div_iff₀ hm').mpr (by exact_mod_cast h)
  have h₂ : (s : ℝ) / m ≤ e + 1 := (div_le_iff₀ hm').mpr (by exact_mod_cast h')
  have hq : 2 * Real.pi * s / (3 * m) - 2 * Real.pi * (e + 1 / 2) / 3 =
      Real.pi / 3 * (2 * (s / m - e) - 1) := by
    field_simp
    ring
  have := cos_half (θ := 2 * Real.pi * s / (3 * m) - 2 * Real.pi * (e + 1 / 2) / 3) (by
    rw [hq, abs_mul, abs_of_pos (by positivity)]
    refine mul_le_of_le_one_right (by positivity) (abs_le.mpr ⟨by linarith, by linarith⟩))
  linarith

private theorem periodic {m n s : ℕ} (hm : m ≠ 0) (hd : m ∣ n) :
    rt m (3 * (s / 3 % n) + s % 3) = rt m s := by
  obtain ⟨k, rfl⟩ := hd
  have hm' : (m : ℝ) ≠ 0 := by exact_mod_cast hm
  have h₁ := Nat.div_add_mod s 3
  have h₂ := Nat.div_add_mod (s / 3) (m * k)
  set q := s / 3 / (m * k)
  set r := s / 3 % (m * k)
  have hs : (s : ℝ) = (3 * r + s % 3 : ℕ) + 3 * m * (k * q : ℕ) := by
    have : s = 3 * r + s % 3 + 3 * m * (k * q) := by nlinarith
    exact_mod_cast this
  unfold rt
  rw [hs]
  have ha : 2 * Real.pi * ((3 * r + s % 3 : ℕ) + 3 * m * (k * q : ℕ)) / (3 * m) =
      2 * Real.pi * (3 * r + s % 3 : ℕ) / (3 * m) + (k * q : ℕ) * (2 * Real.pi) := by
    field_simp
  rw [ha, Complex.exp_mul_I, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
    ← Complex.ofReal_cos, ← Complex.ofReal_sin, Real.cos_add_nat_mul_two_pi,
    Real.sin_add_nat_mul_two_pi]

/-! ### Validity of the data in each kind of cell -/

variable {a c : Fin 3 → ℝ} {b b₁ b₂ : ℝ} {s : ℕ}

private theorem validX_outer (hm : m ≠ 0) (ha : ∀ k, 0 ≤ a k) (hc : ∀ k, c k = 0) (h₁ : 0 ≤ b₁)
    (h₂ : 0 ≤ b₂) (hb : b₁ + b₂ = b / 2) (hs : ∑ k, a k + b = 1) {e : ℕ} (he : e * m ≤ s)
    (he' : s + 1 ≤ (e + 1) * m) (hz : a (thd e) = 0) :
    ValidX m (a, b₁ * rt m s + b₂ * rt m (s + 1), c) := by
  have hsc : ∑ k, c k = 0 := Finset.sum_eq_zero fun k _ ↦ hc k
  have hn := ring_norm hm s h₁ h₂
  have hsa : 0 ≤ ∑ k, a k := Finset.sum_nonneg fun k _ ↦ ha k
  refine ⟨ha, fun k ↦ (hc k).ge, Or.inr hsc, fun _ h ↦ ?_, fun _ h h' ↦ ?_, Or.inl hsc,
    ⟨_, hz⟩, ?_⟩
  · have h := congrArg (pr (thd e)) h
    simp only [pr_add, pr_mul, pr_emb, hz, pr_zero] at h
    have k₁ := mul_le_mul_of_nonneg_left (ring_side hm he (by omega)) h₁
    have k₂ := mul_le_mul_of_nonneg_left (ring_side hm (by omega) he') h₂
    linarith
  · simp only at h h'
    rw [h', norm_zero] at hn
    linarith
  · simp only [hsc]
    linarith

private theorem validX_inner (hm : m ≠ 0) (ha : ∀ k, a k = 0) (hc : ∀ k, 0 ≤ c k) (h₁ : 0 ≤ b₁)
    (h₂ : 0 ≤ b₂) (hb : b₁ + b₂ = b / 2) (hs : b + ∑ k, c k = 1) (hz : c (thd s) = 0) :
    ValidX m (a, b₁ * rt m s + b₂ * rt m (s + 1), c) := by
  have hsa : ∑ k, a k = 0 := Finset.sum_eq_zero fun k _ ↦ ha k
  have hn := ring_norm hm s h₁ h₂
  refine ⟨fun k ↦ (ha k).ge, hc, Or.inl hsa, fun h h' ↦ ?_, fun h _ h' ↦ ?_,
    Or.inr ⟨_, hz, ring_pow hm s h₁ h₂⟩, ⟨0, ha 0⟩, ?_⟩
  · simp only at h h'
    rw [emb_zero (fun k ↦ (ha k).ge) hsa, zero_add] at h'
    rw [h', norm_zero] at hn
    linarith
  · simp only at h h'
    rw [h', norm_zero] at hn
    linarith
  · simp only [hsa]
    linarith

private theorem validY_outer (hm : m ≠ 0) (ha : ∀ k, 0 ≤ a k) (h₁ : 0 ≤ b₁)
    (h₂ : 0 ≤ b₂) (hb : b₁ + b₂ = b / 2) (hs : ∑ k, a k + b = 1) (hz : a (thd s) = 0) :
    ValidY m (a, b₁ * rt m s + b₂ * rt m (s + 1)) := by
  have hn := ring_norm hm s h₁ h₂
  refine ⟨ha, ?_, Or.inr ?_, _, hz, ring_pow hm s h₁ h₂⟩ <;> simp only <;> linarith

private theorem validY_inner (hm : m ≠ 0) (ha : ∀ k, a k = 0) (h₁ : 0 ≤ b₁)
    (h₂ : 0 ≤ b₂) (hb : b₁ + b₂ = b / 2) (hs : b ≤ 1) :
    ValidY m (a, b₁ * rt m s + b₂ * rt m (s + 1)) := by
  have hsa : ∑ k, a k = 0 := Finset.sum_eq_zero fun k _ ↦ ha k
  have hn := ring_norm hm s h₁ h₂
  refine ⟨fun k ↦ (ha k).ge, ?_, Or.inl hsa, thd s, ha _, ring_pow hm s h₁ h₂⟩
  simp only [hsa]
  linarith

end Ring

section TowerPart

variable {V W : Type}

/-- An integer cochain, with the number of vertices left implicit. -/
public abbrev Co (V : Type) := List V → ℤ

/-- Alternating deletion of vertices, including the augmentation. -/
public def δ (c : Co V) : Co V
  | [] => 0
  | x :: s => c s - δ (fun l ↦ c (x :: l)) s

private def prism (f g : V → W) (c : Co W) : Co V
  | [] => 0
  | x :: s => c (f x :: g x :: s.map g) - prism f g (fun l ↦ c (f x :: l)) s

private theorem δ_sub (c d : Co V) : δ (c - d) = δ c - δ d := by
  ext s
  induction s generalizing c d with
  | nil => simp [δ]
  | cons x s ih =>
    rw [Pi.sub_apply, δ, δ, δ, Pi.sub_apply]
    rw [show (fun l ↦ (c - d) (x :: l)) =
      ((fun l ↦ c (x :: l)) - (fun l ↦ d (x :: l)) : Co V) from rfl, ih]
    simp only [Pi.sub_apply]
    abel

private theorem δδ (c : Co V) (s : List V) : δ (δ c) s = 0 := by
  induction s generalizing c with
  | nil => rfl
  | cons x s ih =>
    rw [δ, show (fun l ↦ δ c (x :: l)) = c - δ (fun l ↦ c (x :: l)) from funext fun _ ↦
      by rw [δ]; rfl, δ_sub, Pi.sub_apply, ih, sub_zero, sub_self]

private theorem δ_map (f : V → W) (c : Co W) (s : List V) :
    δ (fun l ↦ c (l.map f)) s = δ c (s.map f) := by
  induction s generalizing c with
  | nil => rfl
  | cons x s ih =>
    simp only [δ, List.map_cons]
    exact congrArg (c (s.map f) - ·) (ih (fun l ↦ c (f x :: l)))

private theorem prism_sub (f g : V → W) (c d : Co W) (s : List V) :
    prism f g (c - d) s = prism f g c s - prism f g d s := by
  induction s generalizing c d with
  | nil => simp [prism]
  | cons x s ih =>
    rw [prism, prism, prism, Pi.sub_apply]
    rw [show (fun l ↦ (c - d) (f x :: l)) =
      ((fun l ↦ c (f x :: l)) - (fun l ↦ d (f x :: l)) : Co W) from rfl, ih]
    abel

private theorem identity (f g : V → W) (c : Co W) (s : List V) :
    δ (prism f g c) s + prism f g (δ c) s = c (s.map g) - c (s.map f) := by
  induction s generalizing c with
  | nil => simp [δ, prism]
  | cons x s ih =>
    have hp : (fun l ↦ prism f g c (x :: l)) =
        ((fun l ↦ c (f x :: g x :: l.map g)) - prism f g (fun l ↦ c (f x :: l)) : Co V) :=
      funext fun _ ↦ by rw [prism]; rfl
    have hd : (fun l ↦ δ c (f x :: l)) = c - δ (fun l ↦ c (f x :: l)) :=
      funext fun _ ↦ by rw [δ]; rfl
    rw [δ, hp, δ_sub, Pi.sub_apply, prism, hd, prism_sub, δ, δ, List.map_cons, List.map_cons]
    have hh := δ_map g (fun l ↦ c (f x :: g x :: l)) s
    rw [hh]
    have hi := ih fun l ↦ c (f x :: l)
    linear_combination (norm := abel) hi

private theorem prism_small (f g : V → W) (c : Co W) {s : List V} {U : Set W}
    (h : ∀ x ∈ s, f x ∈ U ∧ g x ∈ U) (hz : ∀ l : List W, (∀ x ∈ l, x ∈ U) → c l = 0) :
    prism f g c s = 0 := by
  induction s generalizing c with
  | nil => rfl
  | cons x s ih =>
    simp only [List.forall_mem_cons] at h
    rw [prism, hz _ (by
      simp only [List.forall_mem_cons, List.forall_mem_map]
      exact ⟨h.1.1, h.1.2, fun _ hy ↦ (h.2 _ hy).2⟩), ih _ h.2, sub_zero]
    exact fun l hl ↦ hz _ (List.forall_mem_cons.mpr ⟨h.1.1, hl⟩)

private theorem δ_local {s : List V} {c d : Co V} (h : ∀ l : List V, l ⊆ s →
    l.length + 1 = s.length → c l = d l) : δ c s = δ d s := by
  induction s generalizing c d with
  | nil => rfl
  | cons x s ih =>
    rw [δ, δ, h _ (List.subset_cons_of_subset _ (List.Subset.refl _)) rfl]
    exact congrArg (d s - ·) (ih fun l hl hn ↦ h _ (List.cons_subset_cons _ hl) (by simp [hn]))

private theorem δ_zero {s : List V} {c : Co V} (h : ∀ l : List V, l ⊆ s →
    l.length + 1 = s.length → c l = 0) : δ c s = 0 := by
  rw [δ_local (d := c - c) (fun l hl hn ↦ by simp [h l hl hn]), δ_sub]
  simp

/-- The oriented test on k-simplices. -/
public def orient : ℕ → Co ℕ
  | 0 => δ (fun l ↦ if l = [] then 1 else 0)
  | k + 1 => δ (fun l ↦ if ∀ i ∈ l, i ≤ k then orient k l else 0)

private theorem closed (k : ℕ) (s : List ℕ) : δ (orient k) s = 0 := by
  cases k <;> rw [orient] <;> exact δδ _ _

private theorem full {k : ℕ} {s : List ℕ} (h : orient k s ≠ 0) :
    (∀ i < k, i ∈ s) ∧ ∃ i ∈ s, k ≤ i := by
  induction k generalizing s with
  | zero =>
    cases s with
    | nil => exact False.elim (h rfl)
    | cons x s => exact ⟨by simp, x, by simp⟩
  | succ k ih =>
    have h' : ∃ l : List ℕ, l ⊆ s ∧ (∀ i ∈ l, i ≤ k) ∧ orient k l ≠ 0 := by
      by_contra! hn
      apply h
      rw [orient]
      exact δ_zero fun l hl _ ↦ by split <;> [exact hn _ hl ‹_›; rfl]
    obtain ⟨l, hl, ha, hb⟩ := h'
    obtain ⟨hm, i, hi, hi'⟩ := ih hb
    have he := le_antisymm (ha i hi) hi'
    subst i
    constructor
    · intro j hj
      rcases (Nat.lt_succ_iff.1 hj).eq_or_lt with rfl | hj
      · exact hl hi
      exact hl (hm j hj)
    by_contra! hn
    apply h
    rw [orient, δ_local (d := orient k) (fun l hl _ ↦ ite_eq_left
      (fun i hi ↦ Nat.lt_succ_iff.1 (hn i (hl hi)))), closed]

private theorem six {s : List ℕ} (hs : ∀ i ∈ s, i < 6) (h : orient 5 s ≠ 0) :
    ∀ i : Fin 6, i.val ∈ s := by
  obtain ⟨hm, j, hj, hi⟩ := full h
  have he := hs j hj
  intro i
  by_cases hi' : i.val < 5
  · exact hm _ hi'
  rwa [show i.val = j by omega]

/-- Cochains that vanish on lists carried by a proper face of the standard simplex. -/
public def Rel (A : V → Set (Fin 6)) (c : Co V) : Prop :=
  ∀ i s, (∀ x ∈ s, i ∉ A x) → c s = 0

/-- A relative five-cycle modulo m, supported on the given lists of vertices,
with nonzero evaluation against the orientation test. -/
public structure Witness (S : Set (List V)) (A : V → Set (Fin 6)) (m : ℤ) where
  /-- The signed chain acting on cochains. -/
  C : Co V →+ ℤ
  /-- The support consists of ordered five-simplices. -/
  length : ∀ s ∈ S, s.length = 6
  /-- Only lists in the support contribute to evaluation. -/
  support : ∀ c : Co V, (∀ s ∈ S, c s = 0) → C c = 0
  /-- The boundary is relative modulo m. -/
  boundary : ∀ c : Co V, Rel A c → m ∣ C (δ c)
  /-- A reference labelling. -/
  label : V → Fin 6
  /-- The labelling respects the carriers. -/
  mem : ∀ x, label x ∈ A x
  /-- Nonzero degree. -/
  degree : ¬m ∣ C (fun l ↦ orient 5 (l.map (fun v ↦ (label v).val)))

variable {S : Set (List V)} {A : V → Set (Fin 6)} {m : ℤ}

/-- A six-coloured simplex exists in every compatible labelling. -/
public theorem Witness.rainbow (w : Witness S A m) (g : V → Fin 6) (hg : ∀ x, g x ∈ A x) :
    ∃ s ∈ S, ∀ i, ∃ x ∈ s, g x = i := by
  let f' := fun x ↦ (w.label x).val
  let g' := fun x ↦ (g x).val
  have hr : Rel A (prism f' g' (orient 5)) := by
    intro i s h
    refine prism_small _ _ _ (U := {k | k < 6 ∧ k ≠ i.val}) (fun x hx ↦ ?_) ?_
    · exact ⟨⟨(w.label x).isLt, fun he ↦ h x hx (Fin.ext he ▸ w.mem x)⟩,
        ⟨(g x).isLt, fun he ↦ h x hx (Fin.ext he ▸ hg x)⟩⟩
    intro l hl
    by_contra hn
    exact (hl _ (six (fun j hj ↦ (hl j hj).1) hn i)).2 rfl
  have he : δ (prism f' g' (orient 5)) =
      ((fun l ↦ orient 5 (l.map g')) - (fun l ↦ orient 5 (l.map f')) : Co V) := by
    funext l
    have h := identity f' g' (orient 5) l
    rwa [prism_small f' g' _ (U := univ) (fun _ _ ↦ ⟨trivial,trivial⟩)
      (fun _ _ ↦ closed _ _), add_zero] at h
  have hd := w.boundary _ hr
  rw [he, map_sub] at hd
  by_contra hn
  have hz : w.C (fun l ↦ orient 5 (l.map g')) = 0 := by
    refine w.support _ fun l hl ↦ ?_
    by_contra hc
    refine hn ⟨l, hl, fun i ↦ ?_⟩
    have h : ∀ j ∈ l.map g', j < 6 := by
      simp only [List.forall_mem_map]
      exact fun x _ ↦ (g x).isLt
    obtain ⟨x,hx,hx'⟩ := List.mem_map.mp (six h hc i)
    exact ⟨x,hx,Fin.ext hx'⟩
  rw [hz, zero_sub, dvd_neg] at hd
  exact w.degree hd

/-- The initial oriented simplex has odd degree. -/
public def initial : Witness ({[5,4,3,2,1,0]} : Set (List (Fin 6))) (fun i ↦ {i}) 2 where
  C := ⟨⟨fun c ↦ c [5,4,3,2,1,0], rfl⟩, fun _ _ ↦ rfl⟩
  length := by simp
  support := fun _ h ↦ h _ rfl
  boundary := by
    intro c hc
    change (2 : ℤ) ∣ δ c [5,4,3,2,1,0]
    simp only [δ, sub_zero]
    rw [hc 5 _ (by decide), hc 4 _ (by decide), hc 3 _ (by decide),
      hc 2 _ (by decide), hc 1 _ (by decide), hc 0 _ (by decide)]
    norm_num
  label := id
  mem := fun _ ↦ rfl
  degree := by
    change ¬ (2 : ℤ) ∣ orient 5 [5,4,3,2,1,0]
    decide

/-- Evaluation on the signed barycentric subdivision. Lists in the new
cochain are flags of faces ordered by decreasing cardinality. -/
public def sd : ℕ → Co (List V) → Co V
  | 0, c => fun _ ↦ c []
  | n+1, c => fun s ↦ δ (sd n (fun l ↦ c (s :: l))) s

private theorem sd_sub (n : ℕ) (c d : Co (List V)) :
    sd n (c - d) = sd n c - sd n d := by
  induction n generalizing c d with
  | zero => rfl
  | succ n ih =>
    funext s
    simp only [sd, Pi.sub_apply]
    rw [show (fun l ↦ c (s :: l) - d (s :: l)) =
      ((fun l ↦ c (s :: l)) - (fun l ↦ d (s :: l)) : Co (List V)) from rfl, ih, δ_sub]
    rfl

private theorem sd_delta (n : ℕ) (c : Co (List V)) : sd (n+1) (δ c) = δ (sd n c) := by
  induction n generalizing c with
  | zero =>
    funext s
    rw [sd]
    simp [sd, δ]
  | succ n ih =>
    funext s
    change δ (sd (n+1) (fun l ↦ δ c (s :: l))) s = _
    rw [show (fun l ↦ δ c (s :: l)) = c - δ (fun l ↦ c (s :: l)) from funext fun _ ↦
      by rw [δ]; rfl, sd_sub, δ_sub, Pi.sub_apply, ih, δδ, sub_zero]

/-- A complete flag descending from a face of size n. -/
public def Flag : ℕ → List V → List (List V) → Prop
  | 0, _, l => l = []
  | n+1, s, l => ∃ t : List V, t ⊆ s ∧ t.length = n ∧ ∃ r, l = s :: r ∧ Flag n t r

private theorem Flag.length {n : ℕ} {s : List V} {l : List (List V)}
    (h : Flag n s l) : l.length = n := by
  induction n generalizing s l with
  | zero => rw [show l = [] from h]; rfl
  | succ n ih =>
    obtain ⟨t,_,_,r,rfl,hr⟩ := h
    rw [List.length_cons, ih hr]

private theorem Flag.sub {n : ℕ} {s : List V} {l : List (List V)}
    (h : Flag n s l) : ∀ t ∈ l, t ⊆ s := by
  induction n generalizing s l with
  | zero => simp [show l = [] from h]
  | succ n ih =>
    obtain ⟨t,ht,_,r,rfl,hr⟩ := h
    simp only [List.forall_mem_cons]
    exact ⟨List.Subset.refl _, fun u hu ↦ fun _ hv ↦ ht (ih hr _ hu hv)⟩

private theorem sd_zero {n : ℕ} {s : List V} (hs : s.length = n) (c : Co (List V))
    (h : ∀ l, Flag n s l → c l = 0) : sd n c s = 0 := by
  induction n generalizing s c with
  | zero => exact h [] rfl
  | succ n ih =>
    rw [sd]
    refine δ_zero fun t ht hl ↦ ih (by omega) _ fun r hr ↦ h _ ?_
    exact ⟨t,ht,by omega,r,rfl,hr⟩

private theorem first {n : ℕ} {s : List V} (hs : s.length = n)
    (c : Co V) (hc : ∀ l : List V, l.length = n → ¬l.Nodup → c l = 0)
    [Inhabited V] : sd n (fun l ↦ c (l.map (fun t ↦ t.headD default))) s = c s := by
  induction n generalizing s c with
  | zero =>
    rw [List.eq_nil_of_length_eq_zero hs]
    rfl
  | succ n ih =>
    cases s with
    | nil => simp at hs
    | cons x s =>
      have hs' : s.length = n := Nat.succ.inj hs
      let d := fun l ↦ c (x :: l)
      have hd : ∀ l : List V, l.length = n → ¬l.Nodup → d l = 0 :=
        fun l hl hn ↦ hc _ (by simp [hl]) fun h ↦ hn (List.nodup_cons.mp h).2
      rw [sd]
      change δ (sd n (fun l ↦ d (l.map (fun t ↦ t.headD default)))) (x :: s) = d s
      rw [δ, ih hs' _ hd, sub_eq_self]
      refine δ_zero fun t ht hl ↦ ?_
      rw [ih (s := x :: t) (by simp [hl, hs']) _ hd]
      exact hc _ (by simp [hl, hs']) (by simp)

private theorem nodup_test (g : V → Fin 6) {l : List V} (hl : l.length = 6)
    (hn : ¬l.Nodup) : orient 5 (l.map (fun x ↦ (g x).val)) = 0 := by
  by_contra hc
  have h : ∀ j ∈ l.map (fun v ↦ (g v).val), j < 6 := by
    simp only [List.forall_mem_map]
    exact fun v _ ↦ (g v).isLt
  have he : (l.map g).toFinset = Finset.univ := by
    apply Finset.eq_univ_of_forall
    intro i
    obtain ⟨v,hv,he⟩ := List.mem_map.mp (six h hc i)
    exact List.mem_toFinset.mpr (List.mem_map.mpr ⟨v,hv,Fin.ext he⟩)
  apply hn
  apply List.Nodup.of_map g
  apply (Multiset.toFinset_card_eq_card_iff_nodup (m := (l.map g : Multiset (Fin 6)))).mp
  change (l.map g).toFinset.card = (l.map g).length
  rw [he]
  simp [hl]

private theorem sd_first {s : List V} (hs : s.length = 6) (f : V → Fin 6) :
    sd 6 (fun l ↦ orient 5 (l.map (fun t ↦ ((t.map f).headD 0).val))) s =
      orient 5 (s.map (fun v ↦ (f v).val)) := by
  cases s with
  | nil => simp at hs
  | cons x s =>
    let : Inhabited V := ⟨x⟩
    let c : Co V := fun l ↦ orient 5 (l.map (fun v ↦ (f v).val))
    have h : ∀ l : List V, l.length = 6 → ¬l.Nodup → c l = 0 :=
      fun _ ↦ nodup_test f
    change _ = c (x :: s)
    rw [← first hs c h]
    apply sub_eq_zero.mp
    rw [← Pi.sub_apply, ← sd_sub]
    refine sd_zero hs _ fun l hl ↦ ?_
    rw [Pi.sub_apply, sub_eq_zero]
    unfold c
    rw [List.map_map]
    congr 1
    apply List.map_congr_left
    intro t ht
    have hne : ∀ {n} {s : List V} {l : List (List V)}, s.length = n →
        Flag n s l → ∀ t ∈ l, t ≠ [] := by
      intro n
      induction n with
      | zero => intro s l _ h; simp [show l = [] from h]
      | succ n ih =>
        intro s l hs h
        obtain ⟨u,_,hu,r,rfl,hr⟩ := h
        exact List.forall_mem_cons.mpr ⟨by intro e; simp [e] at hs, ih hu hr⟩
    cases t with
    | nil => exact (hne hs hl _ ht rfl).elim
    | cons => rfl

/-- All full flags, including the choices of faces produced by subdivision. -/
public def flags (S : Set (List V)) := {l | ∃ s ∈ S, Flag 6 s l}

/-- At a nonempty face its carrier is the union of the carriers of its vertices. -/
public def face (A : V → Set (Fin 6)) : List V → Set (Fin 6)
  | [] => univ
  | v :: t => ⋃ x ∈ v :: t, A x

private theorem sd_add (n : ℕ) (c d : Co (List V)) :
    sd n (c + d) = sd n c + sd n d := by
  have h := sd_sub n (c + d) d
  rw [add_sub_cancel_right] at h
  exact (eq_sub_iff_add_eq.mp h).symm

/-- Barycentric subdivision preserves the relative cycle and its degree. -/
public def Witness.subdivision (w : Witness S A m) : Witness (flags S) (face A) m where
  C := {
    toFun := fun c ↦ w.C (sd 6 c)
    map_zero' := by
      have h := sd_sub (V := V) 6 0 0
      rw [sub_self, sub_self] at h
      rw [h, map_zero]
    map_add' := fun c d ↦ by rw [sd_add, map_add] }
  length := by
    rintro l ⟨s,_,h⟩
    exact h.length
  support := fun c hc ↦ w.support _ fun s hs ↦
    sd_zero (w.length _ hs) c fun l hl ↦ hc l ⟨s,hs,hl⟩
  boundary := by
    intro c hc
    change m ∣ w.C (sd (5+1) (δ c))
    rw [sd_delta]
    apply w.boundary
    intro i s hi
    have h : ∀ {n} {s : List V}, s.length < n → ∀ d : Co (List V), sd n d s = 0 := by
      intro n
      induction n with
      | zero => intro s hs; omega
      | succ n ih =>
        intro s hs d
        rw [sd]
        exact δ_zero fun t _ ht ↦ ih (by omega) _
    by_cases hl : s.length < 5
    · exact h hl c
    -- For larger sets every face occurring in the expansion is still nonempty.
    have h' : ∀ {n} {s : List V}, n ≤ s.length → (∀ x ∈ s, i ∉ A x) →
        ∀ d : Co (List V), (∀ l, (∀ t ∈ l, i ∉ face A t) → d l = 0) → sd n d s = 0 := by
      intro n
      induction n with
      | zero => exact fun _ _ d hd ↦ hd _ (by simp)
      | succ n ih =>
        intro s hs hi d hd
        have he : i ∉ face A s := by
          cases s with
          | nil => simp at hs
          | cons => simpa only [face, mem_iUnion, not_exists] using hi
        rw [sd]
        exact δ_zero fun t ht ht' ↦ ih (by omega) (fun x hx ↦ hi x (ht hx)) _
          fun l hl ↦ hd _ (List.forall_mem_cons.mpr ⟨he,hl⟩)
    exact h' (by omega) hi _ (hc i)
  label := fun s ↦ (s.map w.label).headD 0
  mem := by
    rintro (_|⟨v,s⟩)
    · exact trivial
    exact mem_iUnion₂.mpr ⟨v, List.mem_cons_self, w.mem _⟩
  degree := by
    let c : Co (List V) := fun l ↦ orient 5 (l.map
      (fun t ↦ ((t.map w.label).headD 0).val))
    let d : Co V := fun l ↦ orient 5 (l.map (fun v ↦ (w.label v).val))
    have h := w.support (sd 6 c - d) fun s hs ↦ sub_eq_zero.mpr (sd_first (w.length _ hs) w.label)
    rw [map_sub,sub_eq_zero] at h
    change ¬m ∣ w.C (sd 6 c)
    rw [h]
    exact w.degree

private theorem flag_bound {n : ℕ} {s : List V} {l : List (List V)} (hs : s.length = n)
    (hl : Flag n s l) : ∀ t ∈ l, t.length ≤ n := by
  induction n generalizing s l with
  | zero => simp [show l = [] from hl]
  | succ n ih =>
    obtain ⟨u,_,hu,r,rfl,hr⟩ := hl
    exact List.forall_mem_cons.mpr ⟨hs.le, fun _ h ↦ Nat.le_succ_of_le (ih hu hr _ h)⟩

/-- The low deletions vanish integrally if we test the boundary on a cochain
supported on five-vertex flags containing the three largest ranks. -/
public theorem Witness.cancel (w : Witness S A m) (c : Co (List V))
    (hc : ∀ l, (∀ t ∈ l, t.length ≤ 5) → c l = 0) : w.subdivision.C (δ c) = 0 := by
  change w.C (sd (5+1) (δ c)) = 0
  rw [sd_delta]
  refine w.support _ fun s hs ↦ δ_zero fun t _ ht ↦ ?_
  rw [w.length _ hs] at ht
  refine sd_zero (by omega) _ fun l hl ↦ hc _ ?_
  exact flag_bound (by omega) hl

/-- Integer functions on ordered triples. -/
public abbrev Tri (V : Type) := V → V → V → ℤ

/-- The oriented boundary of a triangle. -/
public def rim (e : V → V → ℤ) : Tri V := fun a b c ↦ e b c - e a c + e a b

/-- Replacing a triangle by a chain of prescribed degree. All three outer
edges are retained and an extra boundary divisible by q is allowed. -/
public structure Replacement (A : V → Set (Fin 6)) (B : W → Set (Fin 6))
    (r : W → V) (d q : ℤ) where
  /-- Inclusion of the original vertices. -/
  old : V → W
  /-- The inclusion respects carriers. -/
  outer : ∀ v, B (old v) ⊆ A v
  /-- Triples supporting the replacement. -/
  cell : V → V → V → W → W → W → Prop
  /-- No extra colour on any simplex. -/
  carry : ∀ a b c x y z, cell a b c x y z → B x ∪ B y ∪ B z ⊆ A a ∪ A b ∪ A c
  /-- The signed replacement chain. -/
  eval : V → V → V → (Tri W →+ ℤ)
  /-- Evaluation depends only on the indicated cells. -/
  support : ∀ a b c (f : Tri W), (∀ x y z, cell a b c x y z → f x y z = 0) → eval a b c f = 0
  /-- Relative boundary formula. -/
  boundary : ∀ a b c (e : W → W → ℤ), q ∣ eval a b c (rim e) -
    d * rim (fun x y ↦ e (old x) (old y)) a b c
  /-- Projection degree on cochains vanishing on repetitions. -/
  degree : ∀ a b c (f : Tri V), (∀ x y, f x x y = 0 ∧ f x y x = 0 ∧ f y x x = 0) →
    eval a b c (fun x y z ↦ f (r x) (r y) (r z)) = d * f a b c

section Replace

variable {B : W → Set (Fin 6)} {r : W → V}
    (H : Replacement A B r m 0) (L : Replacement A B r 1 (m * m))

private def product (φ : Co W) : Co V
  | [a,b,c,d,e,f] => H.eval a b c fun x y z ↦ L.eval d e f
      fun u v w ↦ φ [x,y,z,u,v,w]
  | _ => 0

private def high (φ : Co W) : Co V
  | [a,b,d,e,f] => L.eval d e f fun u v w ↦ φ [H.old a,H.old b,u,v,w]
  | _ => 0

private def low (φ : Co W) : Co V
  | [a,b,c,e,f] => H.eval a b c fun x y z ↦ φ [x,y,z,L.old e,L.old f]
  | _ => 0

private theorem tri_div (t : Tri V →+ ℤ) {k : ℤ} {f g : Tri V}
    (h : ∀ x y z, k ∣ f x y z - g x y z) : k ∣ t f - t g := by
  choose u hu using h
  have he : f - g = k • u := by ext x y z; exact hu x y z
  rw [← map_sub, he, map_zsmul]
  exact dvd_mul_right _ _

private theorem product_delta (φ : Co W) (a b c d e f : V) :
    m * m ∣ product H L (δ φ) [a,b,c,d,e,f] -
      (m * rim (fun x y ↦ high H L φ [x,y,d,e,f]) a b c -
        rim (fun x y ↦ low H L φ [a,b,c,x,y]) d e f) := by
  let p := fun x y ↦ L.eval d e f (fun u v w ↦ φ [x,y,u,v,w])
  let q := fun x y z ↦ rim (fun u v ↦ φ [x,y,z,L.old u,L.old v]) d e f
  have hh := H.boundary a b c p
  rw [zero_dvd_iff,sub_eq_zero] at hh
  have hl : H.eval a b c q = rim (fun x y ↦ low H L φ [a,b,c,x,y]) d e f := by
    let t := fun u v x y z ↦ φ [x,y,z,L.old u,L.old v]
    have he : q = t e f - t d f + t d e := rfl
    rw [he,map_add,map_sub]
    rfl
  change m * m ∣ _ - (m * rim (fun x y ↦ p (H.old x) (H.old y)) a b c - _)
  rw [← hh, ← hl, ← map_sub, product]
  apply tri_div
  intro x y z
  let h := fun a b u v w ↦ φ [a,b,u,v,w]
  let j := fun u v ↦ φ [x,y,z,u,v]
  have he : (fun u v w ↦ δ φ [x,y,z,u,v,w]) =
      h y z - h x z + h x y - rim j := by
    ext u v w
    simp only [δ, Pi.sub_apply, Pi.add_apply, h, j, rim]
    abel
  rw [he,map_sub,map_add,map_sub]
  have hd := L.boundary d e f j
  rw [one_mul] at hd
  change m * m ∣ (p y z - p x z + p x y - L.eval d e f (rim j)) -
    (p y z - p x z + p x y - q x y z)
  rw [sub_sub_sub_cancel_left, ← dvd_neg, neg_sub]
  exact hd

private theorem high_rel {φ : Co W} (h : Rel B φ) : Rel A (high H L φ) := by
  intro i s hs
  unfold high
  split
  · next a b d e f =>
      simp only [List.forall_mem_cons, List.not_mem_nil, IsEmpty.forall_iff,
        implies_true, and_true] at hs
      refine L.support _ _ _ _ fun u v w hcell ↦ h i _ ?_
      have ht : i ∉ B u ∪ B v ∪ B w := fun hi ↦
        (show i ∉ A d ∪ A e ∪ A f by simp [hs]) (L.carry _ _ _ _ _ _ hcell hi)
      simp only [mem_union,not_or] at ht
      simp [ht, show i ∉ B (H.old a) from fun hi ↦ hs.1 (H.outer _ hi),
        show i ∉ B (H.old b) from fun hi ↦ hs.2.1 (H.outer _ hi)]
  rfl

private theorem double_div (C : Co V →+ ℤ) (hs : ∀ c : Co V, (∀ s ∈ S, c s = 0) → C c = 0)
    {q : ℤ} {c d : Co V} (h : ∀ s ∈ S, q ∣ c s - d s) : q ∣ C c - C d := by
  classical
  let a : Co V := fun s ↦ if ht : s ∈ S then (h s ht).choose else 0
  have hz : C (c - d - q • a) = 0 := by
    apply hs
    intro s ht
    rw [Pi.sub_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, sub_eq_zero]
    simp only [a, ht, dite_true]
    exact (h s ht).choose_spec
  rw [map_sub,map_sub,map_zsmul,sub_eq_zero] at hz
  rw [hz]
  exact dvd_mul_right _ _

/-- The joins of the supported triangles, in high-low order. -/
public def joined (S : Set (List V)) : Set (List W) :=
  {s | ∃ a b c d e f, [a,b,c,d,e,f] ∈ S ∧
    ∃ x y z u v w, s = [x,y,z,u,v,w] ∧ H.cell a b c x y z ∧ L.cell d e f u v w}

private def tensor : Co W →+ Co V where
  toFun := product H L
  map_zero' := by
    funext l
    change product H L 0 l = 0
    unfold product
    split
    · next a b c d e f =>
        have h : (fun _ _ _ : W ↦ L.eval d e f 0) = (0 : Tri W) := by
          ext; simp
        exact (congrArg (H.eval a b c) h).trans (map_zero _)
    rfl
  map_add' := by
    intro c d
    funext l
    rw [Pi.add_apply]
    unfold product
    split
    · next a b c' e f g =>
        let t := fun (p : Co W) x y z u v w ↦ p [x,y,z,u,v,w]
        let j := fun p x y z ↦ L.eval e f g (t p x y z)
        have h : j (c + d) = j c + j d := by
          ext x y z
          exact map_add (L.eval e f g) (t c x y z) (t d x y z)
        exact (congrArg (H.eval a b c') h).trans (map_add _ _ _)
    simp

private theorem product_degree (g : V → Fin 6) (a b c d e f : V) :
    product H L (fun s ↦ orient 5 (s.map (fun x ↦ (g (r x)).val))) [a,b,c,d,e,f] =
      m * orient 5 ([a,b,c,d,e,f].map (fun x ↦ (g x).val)) := by
  let t := fun x y z u v w ↦ orient 5 ([x,y,z,u,v,w].map fun j ↦ (g j).val)
  have h : ∀ x y z, L.eval d e f (fun u v w ↦ t x y z (r u) (r v) (r w)) =
      t x y z d e f := by
    intro x y z
    rw [L.degree d e f (t x y z), one_mul]
    intro u v
    unfold t
    refine ⟨nodup_test g rfl ?_, nodup_test g rfl ?_, nodup_test g rfl ?_⟩ <;> simp
  change H.eval a b c (fun x y z ↦ L.eval d e f
    (fun u v w ↦ t (r x) (r y) (r z) (r u) (r v) (r w))) = m * t a b c d e f
  simp only [h]
  apply H.degree a b c (fun x y z ↦ t x y z d e f)
  intro x y
  unfold t
  refine ⟨nodup_test g rfl ?_, nodup_test g rfl ?_, nodup_test g rfl ?_⟩ <;> simp

private theorem sext {s : List V} (hs : s.length = 6) :
    ∃ a b c d e f, s = [a,b,c,d,e,f] := by
  rcases s with _|⟨a,_|⟨b,_|⟨c,_|⟨d,_|⟨e,_|⟨f,_|s⟩⟩⟩⟩⟩⟩ <;> simp_all

end Replace

section Lift

variable {B : W → Set (Fin 6)} {r : W → List V}
    (H : Replacement (face A) B r m 0) (L : Replacement (face A) B r 1 (m * m))

private def selectH (c : Co (List V)) : Co (List V)
  | a :: b :: d :: l => if d.length ≤ 3 then c (a :: b :: d :: l) else 0
  | _ => 0

private def selectL (c : Co (List V)) : Co (List V)
  | a :: b :: d :: l => if a.length = 6 ∧ d.length > 3 then c (a :: b :: d :: l) else 0
  | _ => 0

private theorem bound (w : Witness S A m) (φ : Co W) (hφ : Rel B φ) :
    m * m ∣ w.subdivision.C (product H L (δ φ)) := by
  let p := selectH (high H L φ)
  let q := selectL (low H L φ)
  have hp : m ∣ w.subdivision.C (δ p) := by
    apply w.subdivision.boundary
    intro i l h
    unfold p selectH
    split
    · split
      · exact high_rel H L hφ i _ h
      rfl
    rfl
  have hq : w.subdivision.C (δ q) = 0 := by
    apply w.cancel
    intro l hl
    unfold q selectL
    split
    · next a b d l =>
        have h := hl a List.mem_cons_self
        rw [ite_eq_right (by omega)]
    rfl
  have hf : m * m ∣ w.subdivision.C (m • δ p + δ q) := by
    rw [map_add,map_zsmul,hq,add_zero,smul_eq_mul]
    exact mul_dvd_mul_left _ hp
  suffices h : m * m ∣ w.subdivision.C (product H L (δ φ)) -
      w.subdivision.C (m • δ p + δ q) from (dvd_sub_left hf).mp h
  apply double_div _ w.subdivision.support
  rintro l ⟨a,ha,hl⟩
  obtain ⟨b,_,hb,_,rfl,hl⟩ := hl
  obtain ⟨c,_,hc,_,rfl,hl⟩ := hl
  obtain ⟨d,_,hd,_,rfl,hl⟩ := hl
  obtain ⟨e,_,_,_,rfl,hl⟩ := hl
  obtain ⟨f,_,_,_,rfl,hl⟩ := hl
  obtain ⟨_,_,_,t,rfl,ht⟩ := hl
  have ht' : t = [] := ht
  subst t
  have he : (m • δ p + δ q) [a,b,c,d,e,f] =
      m * rim (fun x y ↦ high H L φ [x,y,d,e,f]) a b c -
        rim (fun x y ↦ low H L φ [a,b,c,x,y]) d e f := by
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, δ, p, q, selectH, selectL,
      w.length a ha, hb, hc, hd, rim]
    norm_num
    ring
  rw [he]
  exact product_delta _ _ _ _ _ _ _ _ _

/-- Join two signed triangle replacements after flag subdivision. Only the
low-degree replacement has a core boundary, divisible by the new modulus.
The high-degree replacement multiplies the degree by the old modulus. -/
public def Witness.replace (w : Witness S A m) (hm : m ≠ 0)
    (hr : ∀ v, w.subdivision.label (r v) ∈ B v) :
    Witness (joined H L (flags S)) B (m * m) where
  C := w.subdivision.C.comp (tensor H L)
  length := by
    rintro _ ⟨_,_,_,_,_,_,_,_,_,_,_,_,_,rfl,_,_⟩
    rfl
  support := by
    intro φ hφ
    apply w.subdivision.support
    intro s hs
    obtain ⟨a,b,c,d,e,f,rfl⟩ := sext (w.subdivision.length _ hs)
    change H.eval a b c _ = 0
    refine H.support _ _ _ _ fun x y z h ↦ L.support _ _ _ _ fun u v w h' ↦ hφ _
      ⟨_,_,_,_,_,_,hs,x,y,z,u,v,w,rfl,h,h'⟩
  boundary := fun φ h ↦ bound H L w φ h
  label := w.subdivision.label ∘ r
  mem := hr
  degree := by
    let g := w.subdivision.label
    let c : Co W := fun s ↦ orient 5 (s.map (fun x ↦ (g (r x)).val))
    let d : Co (List V) := fun s ↦ orient 5 (s.map (fun x ↦ (g x).val))
    have he : w.subdivision.C (tensor H L c - m • d) = 0 := by
      apply w.subdivision.support
      intro s hs
      obtain ⟨a,b,c,d,e,f,rfl⟩ := sext (w.subdivision.length _ hs)
      exact sub_eq_zero.mpr (product_degree H L g _ _ _ _ _ _)
    rw [map_sub,map_zsmul,smul_eq_mul,sub_eq_zero] at he
    change ¬m * m ∣ w.subdivision.C (tensor H L c)
    rw [he, mul_dvd_mul_iff_left hm]
    exact w.subdivision.degree

end Lift

/-! ## Explicit replacement chains -/

/-- A signed collection of triangles and a set of supporting cells. -/
public structure Patch (V : Type) where
  /-- Triangles, in their order of evaluation. -/
  cell : V → V → V → Prop
  /-- Signed evaluation. -/
  eval : Tri V →+ ℤ
  /-- Support of the evaluation. -/
  support : ∀ f, (∀ x y z, cell x y z → f x y z = 0) → eval f = 0

namespace Patch

/-- One positively oriented triangle. -/
public def atom (a b c : V) : Patch V where
  cell := fun x y z ↦ x = a ∧ y = b ∧ z = c
  eval := ⟨⟨fun f ↦ f a b c, rfl⟩, fun _ _ ↦ rfl⟩
  support := fun _ h ↦ h _ _ _ ⟨rfl,rfl,rfl⟩

/-- Formal sum with support the union. -/
public def plus (p q : Patch V) : Patch V where
  cell := fun x y z ↦ p.cell x y z ∨ q.cell x y z
  eval := p.eval + q.eval
  support := fun f h ↦ by
    rw [AddMonoidHom.add_apply, p.support _ (fun _ _ _ h' ↦ h _ _ _ (Or.inl h')),
      q.support _ (fun _ _ _ h' ↦ h _ _ _ (Or.inr h')), add_zero]

/-- Formal difference with support the union. -/
public def minus (p q : Patch V) : Patch V where
  cell := fun x y z ↦ p.cell x y z ∨ q.cell x y z
  eval := p.eval - q.eval
  support := fun f h ↦ by
    rw [AddMonoidHom.sub_apply, p.support _ (fun _ _ _ h' ↦ h _ _ _ (Or.inl h')),
      q.support _ (fun _ _ _ h' ↦ h _ _ _ (Or.inr h')), sub_zero]

/-- The sum of finitely many patches. -/
public def total {n : ℕ} (p : Fin n → Patch V) : Patch V where
  cell := fun x y z ↦ ∃ i, (p i).cell x y z
  eval := ∑ i, (p i).eval
  support := fun f h ↦ by
    rw [AddMonoidHom.finsetSum_apply]
    exact Finset.sum_eq_zero fun i _ ↦ (p i).support _ (fun _ _ _ h' ↦ h _ _ _ ⟨i,h'⟩)

/-- A quadrilateral joining the ordered edge ab to the ordered edge xy. -/
public def square (a b x y : V) := (atom a x y).minus (atom a b y)

/-- One third-turn per square, with a reversed last edge in the boundary chain. -/
public def band (a b c d x y z t : V) :=
  ((square a b x y).plus (square b c y z)).minus (square d c t z)

/-- The closing fan with apex x. -/
public def fan (a b c d x : V) :=
  ((atom x a b).plus (atom x b c)).minus (atom x d c)

private def turn (e : V → V → ℤ) (a b c d : V) := e b c - e d c + e a b

private theorem band_rim (a b c d x y z t : V) (e : V → V → ℤ) :
    (band a b c d x y z t).eval (rim e) =
      turn e x y z t - turn e a b c d + (e a x - e d t) := by
  change (rim e a x y - rim e a b y + (rim e b y z - rim e b c z)) -
    (rim e d t z - rim e d c z) = _
  unfold turn rim
  abel

private theorem fan_rim (a b c d x : V) (e : V → V → ℤ) :
    (fan a b c d x).eval (rim e) = turn e a b c d + (e x a - e x d) := by
  change rim e x a b + rim e x b c - rim e x d c = _
  unfold turn rim
  abel

private theorem band_eval (a b c d x y z t : V) (p : Tri V) :
    (band a b c d x y z t).eval p =
      (p a x y - p a b y + (p b y z - p b c z)) -
        (p d t z - p d c z) := rfl

private theorem fan_eval (a b c d x : V) (p : Tri V) :
    (fan a b c d x).eval p = p x a b + p x b c - p x d c := rfl

private def Good (U : Set V) (p : Patch V) :=
  ∀ x y z, p.cell x y z → x ∈ U ∧ y ∈ U ∧ z ∈ U

private theorem good_atom (U : Set V) (a b c : V) :
    Good U (atom a b c) ↔ a ∈ U ∧ b ∈ U ∧ c ∈ U := by
  simp [Good,atom]

private theorem good_plus (U : Set V) (p q : Patch V) :
    Good U (p.plus q) ↔ Good U p ∧ Good U q :=
  ⟨fun h ↦ ⟨fun _ _ _ hp ↦ h _ _ _ (Or.inl hp), fun _ _ _ hq ↦ h _ _ _ (Or.inr hq)⟩,
    fun h x y z h' ↦ h'.elim (h.1 x y z) (h.2 x y z)⟩

private theorem good_minus (U : Set V) (p q : Patch V) :
    Good U (p.minus q) ↔ Good U p ∧ Good U q := good_plus U p q

private theorem good_total {n : ℕ} (U : Set V) (p : Fin n → Patch V) :
    Good U (total p) ↔ ∀ i, Good U (p i) :=
  ⟨fun h i _ _ _ hp ↦ h _ _ _ ⟨i,hp⟩, fun h x y z ⟨i,hi⟩ ↦ h i x y z hi⟩

end Patch

/-- Vertices created by replacing triangular faces. The natural number indexes
one traversal of a boundary circle and the last coordinate one of its corners. -/
public inductive Node (V : Type)
  | old (v : V)
  | mid (high : Bool) (a b c : V) (i : ℕ) (j : Fin 3)
  | apex (a b c : V)
  | core (a b c : V) (j : Fin 3)

namespace Node

/-- The first vertex projection on new vertices. -/
public def proj : Node V → V
  | old v => v
  | mid _ a _ _ _ _ | apex a _ _ | core a _ _ _ => a

/-- Faces carrying the vertices. -/
public def carrier (A : V → Set (Fin 6)) : Node V → Set (Fin 6)
  | old v => A v
  | mid _ a b c _ _ | apex a b c | core a b c _ => A a ∪ A b ∪ A c

/-- Projection preserves admissible colours of vertices. -/
public theorem mem_carrier (g : V → Fin 6) (hg : ∀ x, g x ∈ A x) (w : Node V) :
    g (proj w) ∈ carrier A w := by
  cases w
  · exact hg _
  all_goals exact Or.inl (Or.inl (hg _))

variable {n : ℕ} [NeZero n]

open Patch

/-- One sector of a disk whose outer rim traverses the three edges n times. -/
public def disk (a b c : V) (i : Fin n) : Patch (Node V) :=
  let l := mid true a b c i.val
  let u := mid true a b c (i+1 : Fin n).val 0
  (band (l 0) (l 1) (l 2) u (old a) (old b) (old c) (old a)).plus
    (fan (l 0) (l 1) (l 2) u (apex a b c))

/-- The corner of the outer triangle joined to a position of the ring, for n traversals.
The three jumps occur after about a quarter, a half and three quarters of the ring, so that
the corner is always at one end of the third of the circle containing the position. -/
public def lab (n s : ℕ) : Fin 3 :=
  if s ≤ 3 * (n / 4) then 0 else if s ≤ 3 * (n / 2) then 1
    else if s < 3 * (3 * n / 4) + 3 then 2 else 0

/-- One sector of a cylinder. The inner rim wraps n times, while the outer rim is traversed
once, with one jump in each of three sectors. Degenerate triangles make the boundary exact. -/
public def cylinder (a b c : V) (i : Fin n) : Patch (Node V) :=
  let l := mid false a b c i.val
  let u := mid false a b c (i+1 : Fin n).val 0
  let j := core a b c
  let o := fun k ↦ old (![a,b,c] (lab n (3 * i.val + k)))
  let strip := band (l 0) (l 1) (l 2) u (o 0) (o 1) (o 2) (o 3)
  let outside := if i.val = n / 4 ∨ i.val = n / 2 then strip
    else if i.val = 3 * n / 4 then (strip.minus (atom (old c) (old c) (old c))).minus
      (atom (old c) (old c) (old c))
    else strip.minus (atom (o 0) (o 0) (o 0))
  outside.minus (band (l 0) (l 1) (l 2) u (j 0) (j 1) (j 2) (j 0))

private theorem lab_next (i : Fin n) (hn : 4 ≤ n) :
    lab n (3 * (i+1 : Fin n).val) = lab n (3 * i.val + 3) := by
  have hi := i.isLt
  rw [Fin.val_add, Fin.val_one', Nat.add_mod_mod]
  by_cases h : i.val + 1 < n
  · rw [Nat.mod_eq_of_lt h, mul_add]
  rw [show i.val + 1 = n by omega, Nat.mod_self, show 3 * i.val + 3 = 3 * n by omega]
  unfold lab
  repeat' split
  all_goals first | rfl | omega

omit [NeZero n] in
/-- The corners in a sector. -/
private theorem lab_sector {i : ℕ} (hn : 4 ≤ n) :
    (i = n / 4 ∧ lab n (3 * i) = 0 ∧ lab n (3 * i + 1) = 1 ∧ lab n (3 * i + 2) = 1 ∧
      lab n (3 * i + 3) = 1) ∨
    (i = n / 2 ∧ lab n (3 * i) = 1 ∧ lab n (3 * i + 1) = 2 ∧ lab n (3 * i + 2) = 2 ∧
      lab n (3 * i + 3) = 2) ∨
    (i = 3 * n / 4 ∧ lab n (3 * i) = 2 ∧ lab n (3 * i + 1) = 2 ∧ lab n (3 * i + 2) = 2 ∧
      lab n (3 * i + 3) = 0) ∨
    (i ≠ n / 4 ∧ i ≠ n / 2 ∧ i ≠ 3 * n / 4 ∧ lab n (3 * i + 1) = lab n (3 * i) ∧
      lab n (3 * i + 2) = lab n (3 * i) ∧ lab n (3 * i + 3) = lab n (3 * i)) := by
  by_cases h₁ : i = n / 4
  · left
    refine ⟨h₁, ?_, ?_, ?_, ?_⟩ <;> unfold lab <;> repeat' split
    all_goals first | rfl | omega
  by_cases h₂ : i = n / 2
  · right; left
    refine ⟨h₂, ?_, ?_, ?_, ?_⟩ <;> unfold lab <;> repeat' split
    all_goals first | rfl | omega
  by_cases h₃ : i = 3 * n / 4
  · right; right; left
    refine ⟨h₃, ?_, ?_, ?_, ?_⟩ <;> unfold lab <;> repeat' split
    all_goals first | rfl | omega
  right; right; right
  refine ⟨h₁, h₂, h₃, ?_, ?_, ?_⟩ <;> unfold lab <;> repeat' split
  all_goals first | rfl | omega

private theorem disk_rim (a b c : V) (e : Node V → Node V → ℤ) :
    (total (disk (n := n) a b c)).eval (rim e) =
      (n : ℤ) * rim (fun x y ↦ e (old x) (old y)) a b c := by
  let f (i : Fin n) := e (mid true a b c i.val 0) (old a) +
    e (apex a b c) (mid true a b c i.val 0)
  have h (i : Fin n) : (disk a b c i).eval (rim e) =
      rim (fun x y ↦ e (old x) (old y)) a b c + (f i - f (i + 1)) := by
    simp only [disk, plus, AddMonoidHom.add_apply, band_rim, fan_rim, f, turn, rim]
    abel
  unfold total
  simp only [AddMonoidHom.finsetSum_apply, h, Finset.sum_add_distrib, Finset.sum_sub_distrib]
  rw [show (∑ i, f (i + 1)) = ∑ i, f i from Equiv.sum_comp (Equiv.addRight 1) f]
  simp

private theorem cylinder_rim (hn : 4 ≤ n) (a b c : V) (e : Node V → Node V → ℤ) :
    (total (cylinder (n := n) a b c)).eval (rim e) =
      rim (fun x y ↦ e (old x) (old y)) a b c - (n : ℤ) * rim
        (fun x y ↦ e (core a b c x) (core a b c y)) 0 1 2 := by
  let f (i : Fin n) := e (mid false a b c i.val 0) (old (![a,b,c] (lab n (3 * i.val)))) -
    e (mid false a b c i.val 0) (core a b c 0)
  let j₁ : Fin n := ⟨n / 4, by omega⟩
  let j₂ : Fin n := ⟨n / 2, by omega⟩
  let j₃ : Fin n := ⟨3 * n / 4, by omega⟩
  have h (i : Fin n) : (cylinder a b c i).eval (rim e) =
      (((if i = j₁ then e (old a) (old b) else 0) + (if i = j₂ then e (old b) (old c) else 0) -
        (if i = j₃ then e (old a) (old c) else 0)) -
        rim (fun x y ↦ e (core a b c x) (core a b c y)) 0 1 2) + (f i - f (i + 1)) := by
    have hl := lab_next i hn
    have e₁ : i = j₁ ↔ i.val = n / 4 := Fin.ext_iff
    have e₂ : i = j₂ ↔ i.val = n / 2 := Fin.ext_iff
    have e₃ : i = j₃ ↔ i.val = 3 * n / 4 := Fin.ext_iff
    simp only [e₁, e₂, e₃, f, hl]
    rcases lab_sector (i := i.val) hn with ⟨h, h₀, h₁, h₂, h₃⟩ | ⟨h, h₀, h₁, h₂, h₃⟩ |
      ⟨h, h₀, h₁, h₂, h₃⟩ | ⟨h, h', h'', h₁, h₂, h₃⟩
    · have k₂ : ¬ i.val = n / 2 := by omega
      have k₃ : ¬ i.val = 3 * n / 4 := by omega
      simp only [cylinder, k₂, k₃, h₀, h₁, h₂, h₃, ← h, add_zero, true_or, ↓reduceIte, minus,
        AddMonoidHom.sub_apply, band_rim, turn, rim, Matrix.cons_val_zero, Matrix.cons_val_one]
      abel
    · have k₂ : ¬ i.val = n / 4 := by omega
      have k₃ : ¬ i.val = 3 * n / 4 := by omega
      simp only [cylinder, k₂, k₃, h₀, h₁, h₂, h₃, ← h, add_zero, or_true, ↓reduceIte, minus,
        AddMonoidHom.sub_apply, band_rim, turn, rim, Matrix.cons_val_two,
        Matrix.cons_val_one, Matrix.cons_val_zero,
        Matrix.tail_cons, Matrix.head_cons]
      abel
    · have k₂ : ¬ i.val = n / 4 := by omega
      have k₃ : ¬ i.val = n / 2 := by omega
      simp only [cylinder, k₂, k₃, h₀, h₁, h₂, h₃, ← h, add_zero, or_self, ↓reduceIte, minus,
        AddMonoidHom.sub_apply, band_rim, turn, rim, Matrix.cons_val_zero, Matrix.cons_val_two,
        Matrix.tail_cons, Matrix.head_cons, atom, AddMonoidHom.coe_mk, ZeroHom.coe_mk]
      abel
    · simp only [cylinder, h, h', h'', h₁, h₂, h₃, add_zero, or_self, ↓reduceIte, minus,
        AddMonoidHom.sub_apply, band_rim, turn, rim, atom, AddMonoidHom.coe_mk, ZeroHom.coe_mk]
      abel
  unfold total
  simp only [AddMonoidHom.finsetSum_apply, h, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  rw [show (∑ i, f (i + 1)) = ∑ i, f i from Equiv.sum_comp (Equiv.addRight 1) f]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, sub_self,
    add_zero, rim]
  ring

private theorem disk_degree (a b c : V) (f : Tri V)
    (hf : ∀ x y, f x x y = 0 ∧ f x y x = 0 ∧ f y x x = 0) :
    (total (disk (n := n) a b c)).eval (fun x y z ↦ f (proj x) (proj y) (proj z)) =
      (n : ℤ) * f a b c := by
  have h (i : Fin n) :
      (disk a b c i).eval (fun x y z ↦ f (proj x) (proj y) (proj z)) = f a b c := by
    simp [disk, plus, band_eval, fan_eval, proj, (hf a a).1, (hf a b).1, (hf a c).1]
  simp [total, h]

private theorem cylinder_degree (hn : 4 ≤ n) (a b c : V) (f : Tri V)
    (hf : ∀ x y, f x x y = 0 ∧ f x y x = 0 ∧ f y x x = 0) :
    (total (cylinder (n := n) a b c)).eval (fun x y z ↦ f (proj x) (proj y) (proj z)) =
      f a b c := by
  let j₂ : Fin n := ⟨n / 2, by omega⟩
  have h (i : Fin n) :
      (cylinder a b c i).eval (fun x y z ↦ f (proj x) (proj y) (proj z)) =
        if i = j₂ then f a b c else 0 := by
    have e₂ : i = j₂ ↔ i.val = n / 2 := Fin.ext_iff
    simp only [e₂]
    rcases lab_sector (i := i.val) hn with ⟨h, h₀, h₁, h₂, h₃⟩ | ⟨h, h₀, h₁, h₂, h₃⟩ |
      ⟨h, h₀, h₁, h₂, h₃⟩ | ⟨h, h', h'', h₁, h₂, h₃⟩
    · have k₂ : ¬ i.val = n / 2 := by omega
      simp [cylinder, k₂, h₀, h₁, h₂, h₃, ← h, minus, band_eval, proj, (hf a a).1, (hf a b).1,
        (hf b a).2.2]
    · simp [cylinder, h₀, h₁, h₂, h₃, ← h, minus, band_eval, proj, (hf a a).1, (hf a c).1,
        (hf c a).2.2]
    · have k₂ : ¬ i.val = n / 4 := by omega
      have k₃ : ¬ i.val = n / 2 := by omega
      simp [cylinder, k₂, k₃, h₀, h₁, h₂, h₃, ← h, minus, band_eval, proj, (hf a a).1,
        (hf c a).2.2, (hf c c).1, (hf a c).1, atom]
    · have k (x) : f a x x = 0 := (hf x a).2.2
      simp [cylinder, h, h', h'', h₁, h₂, h₃, minus, band_eval, proj, (hf a a).1, k, (hf _ _).1,
        atom]
  simp [total, h]

private theorem cylinder_mid (hn : 4 ≤ n) (a b c : V) : (total (cylinder (n := n) a b c)).cell
    (mid false a b c (n / 2) 1) (old c) (old c) := by
  refine ⟨⟨n / 2, by omega⟩, Or.inl ?_⟩
  obtain ⟨h₁, h₂⟩ : lab n (3 * (n / 2) + 1) = 2 ∧ lab n (3 * (n / 2) + 2) = 2 := by
    rcases lab_sector (i := n / 2) hn with h | h | h | h
    · omega
    · exact ⟨h.2.2.1, h.2.2.2.1⟩
    · omega
    exact (h.2.1 rfl).elim
  simp only [or_true, ↓reduceIte, h₁, h₂]
  exact Or.inl (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))

private def region (A : V → Set (Fin 6)) (a b c : V) : Set (Node V) :=
  {x | carrier A x ⊆ A a ∪ A b ∪ A c}

private theorem disk_region (a b c : V) :
    Good (region A a b c) (total (disk (n := n) a b c)) := by
  refine (good_total _ _).2 fun i ↦ ?_
  simp only [disk, band, square, fan, good_plus, good_minus, good_atom,
    region, mem_ofPred_eq, carrier, subset_refl, true_and, and_true]
  grind

private theorem corner_region (a b c : V) (k : Fin 3) : A (![a,b,c] k) ⊆ A a ∪ A b ∪ A c := by
  fin_cases k <;> simp <;> grind

private theorem cylinder_region (a b c : V) :
    Good (region A a b c) (total (cylinder (n := n) a b c)) := by
  refine (good_total _ _).2 fun i ↦ ?_
  have h := corner_region (A := A) a b c
  have hc : A c ⊆ A a ∪ A b ∪ A c := subset_union_right
  by_cases h₁ : i.val = n / 4 ∨ i.val = n / 2
  · simp only [cylinder, h₁, ↓reduceIte, band, square, good_plus, good_minus, good_atom,
      region, mem_ofPred_eq, carrier, subset_refl, h, and_self]
  by_cases h₂ : i.val = 3 * n / 4
  · simp only [cylinder, ite_eq_right h₁, ite_eq_left h₂, band, square, good_plus, good_minus,
      good_atom, region, mem_ofPred_eq, carrier, subset_refl, h, hc, and_self]
  simp only [cylinder, h₁, h₂, ↓reduceIte, band, square, good_plus, good_minus, good_atom,
    region, mem_ofPred_eq, carrier, subset_refl, h, and_self]

private theorem carry {a b c : V} {p : Patch (Node V)} (hp : Good (region A a b c) p)
    (x y z : Node V) (h : p.cell x y z) :
    carrier A x ∪ carrier A y ∪ carrier A z ⊆ A a ∪ A b ∪ A c := by
  obtain ⟨hx,hy,hz⟩ := hp _ _ _ h
  exact union_subset (union_subset hx hy) hz

/-- A disk attached by a map of degree n has boundary n times the old boundary. -/
public def highDisk (A : V → Set (Fin 6)) (n : ℕ) [NeZero n] :
    Replacement A (carrier A) proj n 0 where
  old := old
  outer := fun _ ↦ Subset.rfl
  cell := fun a b c ↦ (total (disk (n := n) a b c)).cell
  carry := fun _ _ _ ↦ carry (disk_region (n := n) _ _ _)
  eval := fun a b c ↦ (total (disk (n := n) a b c)).eval
  support := fun _ _ _ ↦ Patch.support _
  boundary := fun a b c e ↦ by rw [disk_rim,sub_self]
  degree := fun _ _ _ ↦ disk_degree _ _ _

/-- The mapping cylinder of degree n² contributes a multiple of n² at the core. -/
public def lowCylinder (A : V → Set (Fin 6)) (n : ℕ) [NeZero n] (hn : 2 ≤ n) :
    Replacement A (carrier A) proj 1 ((n : ℤ) * n) where
  old := old
  outer := fun _ ↦ Subset.rfl
  cell := fun a b c ↦ (total (cylinder (n := n*n) a b c)).cell
  carry := fun _ _ _ ↦ carry (cylinder_region (n := n*n) _ _ _)
  eval := fun a b c ↦ (total (cylinder (n := n*n) a b c)).eval
  support := fun _ _ _ ↦ Patch.support _
  boundary := fun a b c e ↦ by
    rw [cylinder_rim (by nlinarith),one_mul,Nat.cast_mul,sub_right_comm,sub_self,zero_sub,dvd_neg]
    exact dvd_mul_right _ _
  degree := fun a b c f hf ↦ by rw [one_mul,cylinder_degree (by nlinarith) a b c f hf]

end Node

/-- The supported simplices after both replacements. -/
public def step (S : Set (List V)) (A : V → Set (Fin 6)) (n : ℕ) [NeZero n] (hn : 2 ≤ n) :=
  joined (Node.highDisk (face A) n) (Node.lowCylinder (face A) n hn) (flags S)

/-- The degree of the explicit construction remains nonzero when the modulus
is squared. Neither orientation nor nonvanishing over a field is assumed. -/
public def Witness.step {n : ℕ} [NeZero n] (hn : 2 ≤ n) (w : Witness S A n) :
    Witness (TbeOp1670.step S A n hn) (Node.carrier (face A)) ((n*n : ℕ) : ℤ) := by
  rw [Nat.cast_mul]
  exact w.replace (Node.highDisk (face A) n) (Node.lowCylinder (face A) n hn)
    (by exact_mod_cast NeZero.ne n) (Node.mem_carrier _ w.subdivision.mem)

/-! ## Faces and projections -/

private theorem lists_fin (M : Set V) (hM : M.Finite) (n : ℕ) :
    {l : List V | l.length ≤ n ∧ ∀ x ∈ l, x ∈ M}.Finite := by
  have : Finite M := hM
  refine ((List.finite_length_le M n).image (List.map Subtype.val)).subset ?_
  rintro s ⟨hs,h⟩
  refine ⟨s.attach.map (fun (v : {x // x ∈ s}) ↦ (⟨v.val,h v.val v.property⟩ : M)), ?_, ?_⟩
  · simpa using hs
  simp

/-- Subdivision keeps the support finite. -/
public theorem flags_fin (hS : S.Finite) (w : Witness S A m) : (flags S).Finite := by
  refine (hS.biUnion (fun s hs ↦ lists_fin _ (lists_fin _ (List.finite_toSet s) 6) 6)).subset ?_
  rintro l ⟨s,hs,hl⟩
  refine mem_iUnion₂.mpr ⟨s,hs,hl.length.le,fun t ht ↦ ⟨?_, fun _ hx ↦ hl.sub _ ht hx⟩⟩
  exact flag_bound (w.length _ hs) hl t ht

private def cells (p : Patch V) := {u : V × V × V | p.cell u.1 u.2.1 u.2.2}

private theorem atom_fin (a b c : V) : (cells (Patch.atom a b c)).Finite :=
  (finite_singleton (a,b,c)).subset fun ⟨_,_,_⟩ ⟨h,k,l⟩ ↦ Prod.ext h (Prod.ext k l)

private theorem plus_fin {p q : Patch V} (hp : (cells p).Finite) (hq : (cells q).Finite) :
    (cells (p.plus q)).Finite := hp.union hq

private theorem total_fin {n : ℕ} {p : Fin n → Patch V} (h : ∀ i, (cells (p i)).Finite) :
    (cells (Patch.total p)).Finite :=
  (finite_iUnion h).subset fun _ ⟨i,hi⟩ ↦ mem_iUnion.mpr ⟨i,hi⟩

/-- The explicit replacements keep the support finite. -/
public theorem step_fin {n : ℕ} [NeZero n] (hn : 2 ≤ n) (hS : S.Finite) (w : Witness S A n) :
    (step S A n hn).Finite := by
  let pack := fun (x : Node (List V) × Node (List V) × Node (List V))
      (y : Node (List V) × Node (List V) × Node (List V)) ↦
    [x.1,x.2.1,x.2.2,y.1,y.2.1,y.2.2]
  let patch := fun l : List (List V) ↦
    match l with
    | [a,b,c,d,e,f] => (cells (Patch.total (Node.disk (n := n) a b c)) ×ˢ
        cells (Patch.total (Node.cylinder (n := n*n) d e f)))
    | _ => ∅
  have hf (l) : (patch l).Finite := by
    unfold patch
    split
    · apply Set.Finite.prod
      · apply total_fin
        intro i
        unfold Node.disk Patch.band Patch.square Patch.fan
        repeat' first | apply plus_fin | apply atom_fin
      apply total_fin
      intro i
      unfold Node.cylinder Patch.band Patch.square
      dsimp only
      split
      · repeat' first | apply plus_fin | apply atom_fin
      split <;> repeat' first | apply plus_fin | apply atom_fin
    exact finite_empty
  refine ((flags_fin hS w).biUnion fun l _ ↦ (hf l).image (Function.uncurry pack)).subset ?_
  rintro _ ⟨a,b,c,d,e,f,h,x,y,z,u,v,w,rfl,h',h''⟩
  exact mem_iUnion₂.mpr ⟨_,h,⟨(x,y,z),(u,v,w)⟩,⟨h',h''⟩,rfl⟩

/-- A finite set of supporting simplices and a relative witness. The whole
vertex type need not be finite. -/
public structure Level where
  /-- The vertices. -/
  V : Type
  /-- The allowed ordered simplices. -/
  S : Set (List V)
  /-- The carrier in the initial simplex. -/
  A : V → Set (Fin 6)
  /-- Current modulus. -/
  n : ℕ
  /-- Positive modulus. -/
  pos : NeZero n
  /-- Modulus at least two. -/
  two : 2 ≤ n
  /-- A relative witness. -/
  w : Witness S A n
  /-- Finite support. -/
  fin : S.Finite

attribute [local instance] Level.pos

namespace Level

/-- Initial level. -/
public abbrev base : Level := ⟨Fin 6,_,_,2,by infer_instance,le_rfl,initial,finite_singleton _⟩

/-- A level with the explicit triangle replacements. -/
public abbrev next (D : Level) : Level :=
  ⟨Node (List D.V),_,_,D.n*D.n,by infer_instance,by nlinarith [D.two],D.w.step D.two,
    step_fin D.two D.fin D.w⟩

/-- A subdivision by flags. -/
public abbrev refine (D : Level) : Level :=
  ⟨List D.V,_,_,D.n,D.pos,D.two,D.w.subdivision,flags_fin D.fin D.w⟩

/-- Nonempty faces contained in some supported simplex. -/
public def faces (D : Level) := {U : Set D.V | U.Nonempty ∧ ∃ s ∈ D.S, ∀ x ∈ U, x ∈ s}

/-- A single face. -/
public abbrev Face (D : Level) := ↥D.faces

public instance (D : Level) : Finite D.Face := by
  change D.faces.Finite
  refine (D.fin.biUnion fun l _ ↦ (List.finite_toSet l).powerset).subset ?_
  rintro F ⟨_,s,hs,h⟩
  exact mem_iUnion₂.mpr ⟨s,hs,fun _ hx ↦ h _ hx⟩

/-- Every supported face is finite. -/
public theorem finite_face (D : Level) (F : D.Face) : F.val.Finite := by
  obtain ⟨s,_,h⟩ := F.property.2
  exact (List.finite_toSet s).subset fun _ hx ↦ h _ hx

public instance (D : Level) : Nonempty D.Face := by
  obtain ⟨s,hs,h⟩ := D.w.rainbow D.w.label D.w.mem
  obtain ⟨x,hx,_⟩ := h 0
  exact ⟨{val := {x}, property := ⟨singleton_nonempty _, s,hs,by simpa⟩}⟩

end Level

private theorem flag_chain {l : List (List V)} {n : ℕ} {s : List V}
    (hs : s.length = n) (hl : Flag n s l) :
    (∀ t ∈ l, t ≠ []) ∧ (∀ t ∈ l, ∀ u ∈ l, t ⊆ u ∨ u ⊆ t) := by
  induction n generalizing s l with
  | zero => simp [show l = [] from hl]
  | succ n ih =>
    obtain ⟨t,ht,he,r,rfl,hr⟩ := hl
    obtain ⟨hne,hc⟩ := ih he hr
    have sub (u) (hu : u ∈ r) : u ⊆ s := fun _ hx ↦ ht (hr.sub _ hu hx)
    refine ⟨List.forall_mem_cons.mpr ⟨by intro h; simp [h] at hs,hne⟩,fun a ha b hb ↦ ?_⟩
    rcases List.mem_cons.mp ha with rfl | ha₁ <;> rcases List.mem_cons.mp hb with rfl | hb₁
    · exact Or.inl (List.Subset.refl _)
    · exact Or.inr (sub _ hb₁)
    · exact Or.inl (sub _ ha₁)
    exact hc _ ha₁ _ hb₁

/-- A projection between successive levels. The projections of vertices of
a common simplex form a chain of nonempty faces at the previous level. -/
public structure Link (D E : Level) where
  /-- Each vertex projects to a finite set of earlier vertices. -/
  p : E.V → Set D.V
  /-- The projected sets are nonempty on supported simplices. -/
  ne : ∀ s ∈ E.S, ∀ v ∈ s, (p v).Nonempty
  /-- A common previous simplex supports every projected set. -/
  common : ∀ s ∈ E.S, ∃ t ∈ D.S, ∀ v ∈ s, ∀ x ∈ p v, x ∈ t
  /-- Nesting at a simplex. -/
  chain : ∀ s ∈ E.S, ∀ v ∈ s, ∀ u ∈ s, p v ⊆ p u ∨ p u ⊆ p v
  /-- Carrier compatibility. -/
  carry : ∀ v, ∀ x ∈ p v, D.A x ⊆ E.A v
  /-- Every earlier vertex continues as a singleton. -/
  up : ∀ t ∈ D.S, ∀ x ∈ t, ∃ s ∈ E.S, ∃ v ∈ s, p v = {x}

private theorem flag_point {s : List V} {x : V} (hx : x ∈ s) :
    Flag 6 s [s,[x,x,x,x,x],[x,x,x,x],[x,x,x],[x,x],[x]] := by
  refine ⟨[x,x,x,x,x], ?_,rfl,_,rfl,[x,x,x,x],?_,rfl,_,rfl,[x,x,x],?_,rfl,_,rfl,
    [x,x],?_,rfl,_,rfl,[x],?_,rfl,_,rfl,[],?_,rfl,[],rfl,rfl⟩ <;> simp_all

/-- The ordinary flag projection. -/
public def Level.toRefine (D : Level) : Link D D.refine where
  p := fun (l : List D.V) ↦ {x | x ∈ l}
  ne := by
    rintro l ⟨s,hs,h⟩ t ht
    have hn := (flag_chain (D.w.length _ hs) h).1 t ht
    cases t with
    | nil => contradiction
    | cons x s => exact ⟨x,List.mem_cons_self⟩
  common := by
    rintro l ⟨s,hs,h⟩
    exact ⟨s,hs,fun _ ht _ hx ↦ h.sub _ ht hx⟩
  chain := by
    rintro l ⟨s,hs,h⟩ x hx y hy
    exact ((flag_chain (D.w.length _ hs) h).2 x hx y hy).imp
      (fun u _ hv ↦ u hv) (fun u _ hv ↦ u hv)
  carry := by
    intro v x hx
    change D.A x ⊆ face D.A v
    change x ∈ (v : List D.V) at hx
    cases v with
    | nil => exact subset_univ _
    | cons a l => exact fun _ hu ↦ mem_iUnion₂.mpr ⟨x,hx,hu⟩
  up := by
    intro t ht x hx
    refine ⟨_,⟨t,ht,flag_point hx⟩,[x], ?_, ?_⟩
    · simp
    ext; simp

private theorem node_flag (D : Level) (s : List D.next.V) (h : s ∈ D.next.S) :
    ∃ l ∈ D.refine.S, ∀ x ∈ s, Node.proj x ∈ l := by
  classical
  obtain ⟨a,b,c,d,e,f,hf,x,y,z,u,v,w,rfl,h,h'⟩ := h
  let l := [a,b,c,d,e,f]
  let B : List D.V → Set (Fin 6) := fun t ↦ if t ∈ l then ∅ else univ
  have he : B a ∪ B b ∪ B c = ∅ := by simp [B,l]
  have he' : B d ∪ B e ∪ B f = ∅ := by simp [B,l]
  have h₁ := (Node.highDisk B D.n).carry _ _ _ _ _ _ h
  have h₂ := (Node.lowCylinder B D.n D.two).carry _ _ _ _ _ _ h'
  rw [he] at h₁
  rw [he'] at h₂
  have hm (p : Node (List D.V)) (hp : Node.carrier B p ⊆ ∅) : Node.proj p ∈ l := by
    have hh : B (Node.proj p) ⊆ Node.carrier B p := by
      cases p <;> simp [Node.proj,Node.carrier] <;> grind
    by_contra hn
    exact hp (hh (show (0 : Fin 6) ∈ B (Node.proj p) by simp [B,hn]))
  refine ⟨l,hf,?_⟩
  simp only [List.forall_mem_cons, List.not_mem_nil, IsEmpty.forall_iff, implies_true, and_true]
  rw [union_subset_iff, union_subset_iff] at h₁ h₂
  exact ⟨hm _ h₁.1.1, hm _ h₁.1.2, hm _ h₁.2, hm _ h₂.1.1, hm _ h₂.1.2, hm _ h₂.2⟩

/-- Projection through both replacements. -/
public def Level.toNext (D : Level) : Link D D.next where
  p := fun v ↦ D.toRefine.p (Node.proj v)
  ne := by
    intro s hs v hv
    obtain ⟨l,hl,h⟩ := node_flag D s hs
    exact D.toRefine.ne _ hl _ (h _ hv)
  common := by
    intro s hs
    obtain ⟨l,hl,h⟩ := node_flag D s hs
    obtain ⟨t,ht,ht'⟩ := D.toRefine.common _ hl
    exact ⟨t,ht,fun _ hv ↦ ht' _ (h _ hv)⟩
  chain := by
    intro s hs v hv u hu
    obtain ⟨l,hl,h⟩ := node_flag D s hs
    exact D.toRefine.chain _ hl _ (h _ hv) _ (h _ hu)
  carry := by
    intro v x hx
    refine (D.toRefine.carry _ _ hx).trans ?_
    change face D.A (Node.proj v) ⊆ Node.carrier (face D.A) v
    cases v <;> simp [Node.proj,Node.carrier] <;> grind
  up := by
    intro t ht x hx
    let b := [x,x,x,x,x]
    let c := [x,x,x,x]
    let d := [x,x,x]
    let e := [x,x]
    let f := [x]
    let y := Node.mid true t b c 0 0
    let z := Node.mid false d e f (D.n * D.n / 2) 1
    refine ⟨[y,Node.old t,Node.old b,z,Node.old f,Node.old f],?_,Node.old f,?_,?_⟩
    · refine ⟨t,b,c,d,e,f,⟨t,ht,flag_point hx⟩,_,_,_,_,_,_,rfl,?_,?_⟩
      · exact ⟨(0 : Fin D.n),Or.inl (Or.inl (Or.inl (Or.inl ⟨rfl,rfl,rfl⟩)))⟩
      exact Node.cylinder_mid (by nlinarith [D.two]) d e f
    · simp
    ext; simp [toRefine,Node.proj,f]

section Paths


namespace Link

variable {D E : Level} (T : Link D E)

/-- The projection of a face. -/
public def down (F : E.Face) : D.Face := by
  obtain ⟨hF,h⟩ := F.property
  refine ⟨⋃ x ∈ F.val, T.p x, ?_⟩
  obtain ⟨s,hs,h⟩ := h
  obtain ⟨x,hx⟩ := hF
  obtain ⟨u,hu⟩ := T.ne _ hs _ (h _ hx)
  obtain ⟨t,ht,h'⟩ := T.common _ hs
  refine ⟨⟨u,mem_iUnion₂.mpr ⟨x,hx,hu⟩⟩,t,ht,fun v hv ↦ ?_⟩
  obtain ⟨y,hy,hy'⟩ := mem_iUnion₂.mp hv
  exact h' _ (h _ hy) _ hy'

/-- Projected membership is witnessed by a vertex of the given face. -/
public theorem mem_down {F : E.Face} {v : D.V} :
    v ∈ (T.down F).val ↔ ∃ x ∈ F.val, v ∈ T.p x := by
  change v ∈ ⋃ x ∈ F.val, T.p x ↔ _
  simp only [mem_iUnion, exists_prop]

private theorem ne' (F : E.Face) {x : E.V} (h : x ∈ F.val) : (T.p x).Nonempty := by
  obtain ⟨s,hs,hs'⟩ := F.property.2
  exact T.ne s hs _ (hs' _ h)

private theorem common_down {F G : E.Face} (h : (F.val ∩ G.val).Nonempty) :
    ((T.down F).val ∩ (T.down G).val).Nonempty := by
  obtain ⟨x,hx,hy⟩ := h
  obtain ⟨v,hv⟩ := T.ne' F hx
  exact ⟨v,(T.mem_down).mpr ⟨_,hx,hv⟩,(T.mem_down).mpr ⟨_,hy,hv⟩⟩

private theorem center (F : E.Face) : ∃ v, ∀ G : E.Face, (F.val ∩ G.val).Nonempty →
    v ∈ (T.down G).val := by
  classical
  obtain ⟨x,hx,hmin⟩ := (E.finite_face F).exists_minimalFor
    (fun x ↦ T.p x) F.val F.property.1
  obtain ⟨v,hv⟩ := T.ne' F hx
  obtain ⟨s,hs,ht⟩ := F.property.2
  refine ⟨v,fun G h ↦ ?_⟩
  obtain ⟨y,hy,hy'⟩ := h
  refine (T.mem_down).mpr ⟨_,hy',?_⟩
  rcases T.chain s hs x (ht _ hx) y (ht _ hy) with hl | hl
  · exact hl hv
  exact hmin hy hl hv

end Link

/-- A tower of levels and a link at every step. -/
public structure Tower where
  /-- Finite stages. -/
  D : ℕ → Level
  /-- Projection to the preceding stage. -/
  P : ∀ n, Link (D n) (D (n+1))

namespace Tower

variable (T : Tower)

/-- One face at each level. -/
public abbrev Seq := ∀ k, (T.D k).Face

/-- Coherent sequences of faces. -/
public def threads : Set T.Seq := {x | ∀ n, (T.P n).down (x (n+1)) = x n}

/-- A coherent sequence. -/
public abbrev Thread := ↥T.threads

public instance faceTopology (D : Level) : TopologicalSpace D.Face := ⊥
public instance faceDiscrete (D : Level) : DiscreteTopology D.Face := ⟨rfl⟩

private theorem closed_threads : IsClosed T.threads := by
  unfold threads
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_eq
    ((continuous_of_discreteTopology (f := (T.P n).down)).comp
      (continuous_apply (A := fun k ↦ (T.D k).Face) (n+1))) (continuous_apply n)

public instance threadCompact : CompactSpace T.Thread :=
  isCompact_iff_compactSpace.mp T.closed_threads.isCompact

private def rel (n : ℕ) (x y : T.Thread) := ((x.val n).val ∩ (y.val n).val).Nonempty

private theorem rel_closed (n : ℕ) : IsClosed {p : T.Thread × T.Thread | T.rel n p.1 p.2} := by
  let N := {p : (T.D n).Face × (T.D n).Face | (p.1.val ∩ p.2.val).Nonempty}
  have h : IsClosed N := isClosed_discrete _
  have hc (n) : Continuous (fun x : T.Thread ↦ x.val n) :=
    (continuous_apply (A := fun k ↦ (T.D k).Face) n).comp continuous_subtypeVal
  exact h.preimage (((hc n).comp continuous_fst).prodMk ((hc n).comp continuous_snd))

private theorem rel_down {n : ℕ} {x y : T.Thread} (h : T.rel (n + 1) x y) :
    T.rel n x y := by
  have he := (T.P n).common_down (F := x.val (n+1)) (G := y.val (n+1)) h
  rw [x.property n,y.property n] at he
  exact he

/-- Two coherent sequences represent the same point if the corresponding
faces intersect at every level. -/
public def glue : Setoid T.Thread where
  r := fun x y ↦ ∀ n, ((x.val n).val ∩ (y.val n).val).Nonempty
  iseqv := by
    refine ⟨fun x n ↦ by rw [inter_self]; exact (x.val n).property.1,
      fun {_ _} h n ↦ by rw [inter_comm]; exact h n, fun {x y z} h k n ↦ ?_⟩
    obtain ⟨v,hv⟩ := (T.P n).center (y.val (n+1))
    have hx := hv (x.val (n+1)) (by rw [inter_comm]; exact h _)
    have hz := hv (z.val (n+1)) (k _)
    rw [x.property n] at hx
    rw [z.property n] at hz
    exact ⟨v,hx,hz⟩

/-- The compactum of the tower. -/
public abbrev Space := Quotient T.glue

public instance spaceT2 : T2Space T.Space := by
  apply t2Space_quotient
  change IsClosed {p : T.Thread × T.Thread | ∀ n, T.rel n p.1 p.2}
  simp only [ofPred_forall]
  exact isClosed_iInter T.rel_closed

private theorem ev (n) : Continuous (fun x : T.Thread ↦ x.val n) :=
  (continuous_apply (A := fun k ↦ (T.D k).Face) n).comp continuous_subtypeVal

/-- The open star of a vertex in the space of coherent sequences. -/
public def star (n : ℕ) (v : (T.D n).V) : Set T.Space :=
  {x | ∀ y : T.Thread, Quotient.mk T.glue y = x → v ∈ (y.val n).val}

/-- The star of each vertex is open in the quotient. -/
public theorem star_open (n) (v) : IsOpen (T.star n v) := by
  let N := {s : (T.D n).Face | v ∉ s.val}
  have hc := ((isClosed_discrete N).preimage (T.ev n)).isCompact.image
    (continuous_quotient_mk' (s := T.glue))
  convert hc.isClosed.isOpen_compl using 1
  ext x
  exact ⟨fun h ⟨y,hy,he⟩ ↦ hy (h y he), fun h y hy ↦ by_contra fun hn ↦ h ⟨y,hn,hy⟩⟩

/-- At each level the stars cover the quotient. -/
public theorem star_cover (n) (x : T.Space) : ∃ v, x ∈ T.star n v := by
  obtain ⟨y,rfl⟩ := Quotient.exists_rep x
  obtain ⟨v,hv⟩ := (T.P n).center (y.val (n+1))
  refine ⟨v,fun z hz ↦ ?_⟩
  have h := hv (z.val (n+1)) (Quotient.exact hz.symm (n+1))
  rwa [z.property n] at h

public instance spaceMetrizable : MetrizableSpace T.Space := by
  apply CompactHausdorff.compact_t2_gDelta_diagonal_metrizable
  have he : diagonal T.Space = ⋂ n, ⋃ v, T.star n v ×ˢ T.star n v := by
    ext ⟨x,y⟩
    rw [mem_diagonal_iff,mem_iInter]
    change x = y ↔ _
    constructor
    · rintro rfl n
      obtain ⟨v,hv⟩ := T.star_cover n x
      exact mem_iUnion.mpr ⟨_,hv,hv⟩
    obtain ⟨x,rfl⟩ := Quotient.exists_rep x
    obtain ⟨y,rfl⟩ := Quotient.exists_rep y
    intro h
    apply Quotient.sound
    intro n
    obtain ⟨v,hv,hv'⟩ := mem_iUnion.mp (h n)
    exact ⟨v,hv x rfl,hv' y rfl⟩
  rw [he]
  exact IsGδ.iInter fun n ↦ (isOpen_iUnion fun v ↦
    (T.star_open n v).prod (T.star_open n v)).isGδ

private theorem diameter {U : Set (T.Space × T.Space)} (ho : IsOpen U)
    (hd : ∀ x, (x, x) ∈ U) :
    ∃ n, ∀ x y : T.Thread, T.rel n x y → (Quotient.mk T.glue x, Quotient.mk T.glue y) ∈ U := by
  let F := fun n ↦ {p : T.Thread × T.Thread | T.rel n p.1 p.2}
  let f := Prod.map (Quotient.mk T.glue) (Quotient.mk T.glue)
  have hc : Continuous f := continuous_quotient_mk'.prodMap continuous_quotient_mk'
  have ha : Antitone F := antitone_nat_of_succ_le fun _ _ h ↦ T.rel_down h
  by_contra! hn
  have he : (f ⁻¹' Uᶜ ∩ ⋂ i, F i).Nonempty := by
    apply (ho.isClosed_compl.preimage hc).isCompact.inter_iInter_nonempty F T.rel_closed
    intro s
    obtain ⟨x,y,h,h'⟩ := hn (s.sup id)
    exact ⟨(x,y),h',mem_iInter₂.mpr fun i hi ↦ ha (Finset.le_sup (f := id) hi) h⟩
  obtain ⟨⟨x,y⟩,h,h'⟩ := he
  have he : Quotient.mk T.glue x = Quotient.mk T.glue y :=
    Quotient.sound fun n ↦ mem_iInter.mp h' n
  exact h (show (Quotient.mk T.glue x, Quotient.mk T.glue y) ∈ U by rw [he]; exact hd _)

/-- Coherence through level k. -/
public def OK (k : ℕ) (x : T.Seq) := ∀ i < k, (T.P i).down (x (i+1)) = x i

private theorem extend_back (k) (F : (T.D k).Face) :
    ∃ x : T.Seq, T.OK k x ∧ x k = F := by
  classical
  induction k with
  | zero =>
    let x : T.Seq := fun _ ↦ Classical.arbitrary _
    exact ⟨Function.update x 0 F,fun _ hi ↦ (Nat.not_lt_zero _ hi).elim, by simp⟩
  | succ k ih =>
    obtain ⟨x,hx,he⟩ := ih ((T.P k).down F)
    refine ⟨Function.update x (k+1) F,?_, by simp⟩
    intro i hi
    rw [Function.update_of_ne (by omega : i ≠ k+1)]
    rcases (Nat.lt_succ_iff.mp hi).eq_or_lt with rfl | hi
    · rw [Function.update_self,he]
    rw [Function.update_of_ne (by omega : i+1 ≠ k+1)]
    exact hx i hi

private theorem extend_forward (n) (F : (T.D n).Face) (v) (hF : F.val = {v}) (d : ℕ) :
    ∃ x : T.Seq, T.OK (n+d) x ∧ x n = F ∧ ∃ u, (x (n+d)).val = {u} := by
  induction d with
  | zero =>
    obtain ⟨x,hx,he⟩ := T.extend_back _ F
    exact ⟨x,hx,he,v,by change (x n).val = _; rw [he,hF]⟩
  | succ d ih =>
    obtain ⟨x,hx,he,u,hu⟩ := ih
    obtain ⟨s,hs,hs'⟩ := (x (n+d)).property.2
    obtain ⟨t,ht,w,hw,hp⟩ := (T.P (n+d)).up s hs u (hs' _ (hu.symm ▸ mem_singleton u))
    let G : (T.D (n+d+1)).Face := ⟨{w}, singleton_nonempty _,t,ht,by simpa⟩
    refine ⟨Function.update x (n+d+1) G,?_,?_,w,?_⟩
    · intro i hi
      rw [Function.update_of_ne (by omega : i ≠ n+d+1)]
      change i < n+d+1 at hi
      rcases (Nat.lt_succ_iff.mp hi).eq_or_lt with rfl | hi
      · rw [Function.update_self]
        apply Subtype.ext
        ext j
        rw [Link.mem_down,hu]
        simp [G,hp]
      rw [Function.update_of_ne (by omega : i+1 ≠ n+d+1)]
      exact hx i hi
    · rw [Function.update_of_ne (by omega : n ≠ n+d+1),he]
    change (Function.update x (n+d+1) G (n+d+1)).val = {w}
    rw [Function.update_self]

/-- A coherent sequence through each supported vertex. -/
public theorem through (n) (s) (hs : s ∈ (T.D n).S) (v) (hv : v ∈ s) :
    ∃ x : T.Thread, (x.val n).val = {v} := by
  let F : (T.D n).Face := ⟨{v},singleton_nonempty _,s,hs,by simpa⟩
  let E := fun i ↦ {x : T.Seq | (T.P i).down (x (i+1)) = x i}
  have he (i) : IsClosed (E i) :=
    isClosed_eq ((continuous_of_discreteTopology (f := (T.P i).down)).comp
      (continuous_apply (A := fun k ↦ (T.D k).Face) (i+1))) (continuous_apply i)
  have hc : IsClosed {x : T.Seq | x n = F} :=
    isClosed_eq (continuous_apply n) continuous_const
  have h : ({x : T.Seq | x n = F} ∩ ⋂ i, E i).Nonempty := by
    apply hc.isCompact.inter_iInter_nonempty E he
    intro u
    obtain ⟨x,hx,he,_⟩ := T.extend_forward n F v rfl (u.sup id + 1)
    refine ⟨x,he,mem_iInter₂.mpr fun i hi ↦ hx i ?_⟩
    have h : i ≤ u.sup id := Finset.le_sup (f := id) hi
    omega
  obtain ⟨x,hx,hx'⟩ := h
  refine ⟨⟨x,fun i ↦ mem_iInter.mp hx' i⟩,?_⟩
  exact congrArg Subtype.val (show x n = F from hx)

private theorem descend (x : T.Thread) (n) (v) (hv : v ∈ (x.val n).val) :
    ∃ z ∈ (x.val (n+1)).val, (T.D n).A v ⊆ (T.D (n+1)).A z := by
  rw [← x.property n,Link.mem_down] at hv
  obtain ⟨z,hz,h⟩ := hv
  exact ⟨z,hz,(T.P n).carry _ _ h⟩

private theorem climb (x : T.Thread) (v) (hv : v ∈ (x.val 0).val) (n : ℕ) :
    ∃ z ∈ (x.val n).val, (T.D 0).A v ⊆ (T.D n).A z := by
  induction n with
  | zero => exact ⟨v,hv,Subset.rfl⟩
  | succ n ih =>
    obtain ⟨u,hu,h⟩ := ih
    obtain ⟨z,hz,h'⟩ := T.descend x n u hu
    exact ⟨z,hz,h.trans h'⟩

/-- In any compatible metric the stars have arbitrarily small mesh,
uniformly over all vertices of a level. -/
public theorem mesh (U : Set (T.Space × T.Space)) (ho : IsOpen U) (hd : ∀ x, (x, x) ∈ U) :
    ∃ n, ∀ k ≥ n, ∀ s ∈ (T.D k).S, ∀ x y : T.Thread,
      (∃ v ∈ s, v ∈ (x.val k).val) → (∃ v ∈ s, v ∈ (y.val k).val) →
      (Quotient.mk T.glue x, Quotient.mk T.glue y) ∈ U := by
  obtain ⟨n,hn⟩ := T.diameter ho hd
  refine ⟨n+1,?_⟩
  rintro (_|k) hk s hs x y ⟨u,hu,hu'⟩ ⟨v,hv,hv'⟩
  · omega
  apply hn
  have h : T.rel k x y := by
    unfold rel
    rw [← x.property k,← y.property k]
    have h : ((T.P k).p u ∩ (T.P k).p v).Nonempty := by
      rcases (T.P k).chain _ hs u hu v hv with h | h
      · obtain ⟨w,hw⟩ := (T.P k).ne _ hs _ hu
        exact ⟨w,hw,h hw⟩
      obtain ⟨w,hw⟩ := (T.P k).ne _ hs _ hv
      exact ⟨w,h hw,hw⟩
    obtain ⟨w,hw,hw'⟩ := h
    exact ⟨w,Link.mem_down _ |>.mpr ⟨_,hu',hw⟩, Link.mem_down _ |>.mpr ⟨_,hv',hw'⟩⟩
  have hm : Antitone (fun j ↦ {p : T.Thread × T.Thread | T.rel j p.1 p.2}) :=
    antitone_nat_of_succ_le fun _ _ hh ↦ T.rel_down hh
  exact hm (Nat.succ_le_succ_iff.mp hk) (show (x,y) ∈ {p | T.rel k p.1 p.2} from h)

/-- Every tower of this form has covering dimension at least five. -/
public theorem lower : ¬ OpenProblems.CoveringDimLe 4 T.Space := by
  classical
  let := metrizableSpaceMetric T.Space
  let U := fun i ↦ ⋃ v, ⋃ (_ : (T.D 0).w.label v = i), T.star 0 v
  have ho (i) : IsOpen (U i) :=
    isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ T.star_open 0 _
  have hc : ⋃ i, U i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v,h⟩ := T.star_cover 0 x
    exact mem_iUnion.mpr ⟨_,mem_iUnion₂.mpr ⟨v,rfl,h⟩⟩
  intro hd
  obtain ⟨G,hG,hG',hGc,hcard⟩ := DimBasic.coveringDimLe_iff.mp hd 6 U ho hc
  obtain ⟨ε,hε,hb⟩ := lebesgue_number_lemma_of_metric isCompact_univ hG hGc.ge
  obtain ⟨n,h⟩ := T.mesh {p | dist p.1 p.2 < ε}
    (isOpen_lt (continuous_fst.dist continuous_snd) continuous_const) (fun x ↦ by simpa)
  let Active (v : (T.D n).V) := ∃ s ∈ (T.D n).S, v ∈ s
  have hx (v : (T.D n).V) (hv : Active v) : ∃ x : T.Thread, (x.val n).val = {v} := by
    obtain ⟨s,hs,hv⟩ := hv
    exact T.through n s hs _ hv
  choose x he using hx
  choose g hg using fun v hv ↦ hb (Quotient.mk T.glue (x v hv)) (mem_univ _)
  let f := fun v ↦ if h : Active v then g v h else (T.D n).w.label v
  have hmem (v) : f v ∈ (T.D n).A v := by
    by_cases hv : Active v
    · rw [show f v = g v hv from dite_eq_left hv]
      obtain ⟨y,hy,hy'⟩ := mem_iUnion₂.mp (hG' _ (hg v hv (Metric.mem_ball_self hε)))
      obtain ⟨z,hz,hz'⟩ := T.climb (x v hv) y (hy' _ rfl) n
      rw [he v hv,mem_singleton_iff] at hz
      rw [← hy,← hz]
      exact hz' ((T.D 0).w.mem _)
    rw [show f v = (T.D n).w.label v from dite_eq_right hv]
    exact (T.D n).w.mem _
  obtain ⟨s,hs,hf⟩ := (T.D n).w.rainbow f hmem
  obtain ⟨u,hu,_⟩ := hf 0
  have h₀ : Active u := ⟨s,hs,hu⟩
  let z := Quotient.mk T.glue (x u h₀)
  have hall : {i | z ∈ G i} = univ := by
    refine eq_univ_of_forall fun i ↦ ?_
    obtain ⟨v,hv,rfl⟩ := hf i
    have h₁ : Active v := ⟨s,hs,hv⟩
    rw [show f v = g v h₁ from dite_eq_left h₁]
    exact hg v h₁ (h n le_rfl s hs (x u h₀) (x v h₁)
      ⟨_,hu,by rw [he]; rfl⟩ ⟨_,hv,by rw [he]; rfl⟩)
  have hh := hcard z
  rw [hall] at hh
  simp at hh

/-- All towers of these projections have dimension at most five. -/
public theorem upper : OpenProblems.CoveringDimLe 5 T.Space := by
  classical
  let := metrizableSpaceMetric T.Space
  apply DimBasic.coveringDimLe_iff.mpr
  intro m U ho hc
  obtain ⟨ε,hε,hb⟩ := lebesgue_number_lemma_of_metric isCompact_univ ho hc.ge
  obtain ⟨n,h⟩ := T.mesh {p | dist p.1 p.2 < ε}
    (isOpen_lt (continuous_fst.dist continuous_snd) continuous_const) (fun x ↦ by simpa)
  have hm (v : (T.D n).V) (hv : (T.star n v).Nonempty) :
      ∃ i, T.star n v ⊆ U i := by
    obtain ⟨x,hx⟩ := hv
    obtain ⟨i,hi⟩ := hb x (mem_univ _)
    obtain ⟨x,rfl⟩ := Quotient.exists_rep x
    refine ⟨i,fun y hy ↦ hi ?_⟩
    obtain ⟨y,rfl⟩ := Quotient.exists_rep y
    obtain ⟨s,hs,h'⟩ := (x.val n).property.2
    have hv := h' v (hx _ rfl)
    exact h n le_rfl s hs y x ⟨v,hv,hy _ rfl⟩ ⟨v,hv,hx _ rfl⟩
  choose f hf using hm
  let F := fun i ↦ ⋃ v, ⋃ h, ⋃ (_ : f v h = i), T.star n v
  refine ⟨F,fun i ↦ isOpen_iUnion fun v ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion
    fun _ ↦ T.star_open n v,?_,?_,?_⟩
  · intro i x hx
    obtain ⟨v,hv,h⟩ := mem_iUnion₂.mp hx
    obtain ⟨rfl,hm⟩ := mem_iUnion.mp h
    exact hf _ hv hm
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v,hv⟩ := T.star_cover n x
    exact mem_iUnion.mpr ⟨_,mem_iUnion₂.mpr ⟨v,⟨x,hv⟩,mem_iUnion.mpr ⟨rfl,hv⟩⟩⟩
  intro x
  obtain ⟨x,rfl⟩ := Quotient.exists_rep x
  obtain ⟨s,hs,hf⟩ := (x.val n).property.2
  let P := {i | Quotient.mk T.glue x ∈ F i}
  have hsel (i : P) : ∃ v ∈ s, ∃ h, f v h = i.val := by
    obtain ⟨v,hv,h⟩ := mem_iUnion₂.mp i.property
    obtain ⟨he,h⟩ := mem_iUnion.mp h
    exact ⟨v,hf _ (h x rfl),hv,he⟩
  choose g hg hh using hsel
  let u : P → ↥s.toFinset := fun i ↦ ⟨g i,List.mem_toFinset.mpr (hg i)⟩
  have hi : Function.Injective u := by
    intro i j hij
    obtain ⟨p,hp⟩ := hh i
    obtain ⟨q,hq⟩ := hh j
    have he : g i = g j := congrArg Subtype.val hij
    exact Subtype.ext (hp.symm.trans (by simpa only [he] using hq))
  change P.ncard ≤ 6
  rw [← Nat.card_coe_set_eq]
  refine (Nat.card_le_card_of_injective u hi).trans ?_
  rw [Nat.card_eq_fintype_card,Fintype.card_coe]
  exact (List.toFinset_card_le s).trans ((T.D n).w.length _ hs).le

end Tower

/-- The levels, with both replacements at every step. -/
public def lev : ℕ → Level
  | 0 => Level.base
  | n+1 => (lev n).next

/-- The tower used for the counterexample. -/
public def tower : Tower where
  D := lev
  P := fun n ↦ (lev n).toNext

end Paths

end TowerPart

/-! ## Cells of the replacements in terms of ring positions -/

section Cells

namespace Patch

variable {V : Type}

/-- A property of all triangles of a patch. -/
def Within (Q : V → V → V → Prop) (p : Patch V) : Prop := ∀ x y z, p.cell x y z → Q x y z

private theorem within_atom {Q : V → V → V → Prop} {a b c : V} (h : Q a b c) :
    Within Q (atom a b c) := by
  rintro _ _ _ ⟨rfl, rfl, rfl⟩
  exact h

private theorem within_plus {Q : V → V → V → Prop} {p q : Patch V} (hp : Within Q p)
    (hq : Within Q q) : Within Q (p.plus q) := fun x y z h ↦ h.elim (hp x y z) (hq x y z)

private theorem within_minus {Q : V → V → V → Prop} {p q : Patch V} (hp : Within Q p)
    (hq : Within Q q) : Within Q (p.minus q) := fun x y z h ↦ h.elim (hp x y z) (hq x y z)

private theorem within_band {Q : V → V → V → Prop} {a b c d x y z t : V} (h₁ : Q a x y)
    (h₂ : Q a b y) (h₃ : Q b y z) (h₄ : Q b c z) (h₅ : Q d t z) (h₆ : Q d c z) :
    Within Q (band a b c d x y z t) :=
  within_minus (within_plus (within_minus (within_atom h₁) (within_atom h₂))
    (within_minus (within_atom h₃) (within_atom h₄)))
      (within_minus (within_atom h₅) (within_atom h₆))

end Patch

namespace Node

open Patch

variable {V : Type}

/-- The residue of a position as a corner. -/
def res (s : ℕ) : Fin 3 := ⟨s % 3, Nat.mod_lt _ (by norm_num)⟩

/-- The ring vertex at a position, for n traversals. -/
def ringAt (b : Bool) (τ : Fin 3 → V) (n s : ℕ) : Node V :=
  mid b (τ 0) (τ 1) (τ 2) (s / 3 % n) (res s)

/-- Vertices of a cell of the outer band of a cylinder. -/
def low₁ (τ : Fin 3 → V) (n s : ℕ) (v : Node V) : Prop :=
  v = ringAt false τ n s ∨ v = ringAt false τ n (s + 1) ∨ v = old (τ (lab n s)) ∨
    v = old (τ (lab n (s + 1)))

/-- Vertices of a cell of the inner band of a cylinder. -/
def low₂ (τ : Fin 3 → V) (n s : ℕ) (v : Node V) : Prop :=
  v = ringAt false τ n s ∨ v = ringAt false τ n (s + 1) ∨ v = core (τ 0) (τ 1) (τ 2) (res s) ∨
    v = core (τ 0) (τ 1) (τ 2) (res (s + 1))

/-- Vertices of a cell of the band of a disk. -/
def high₁ (τ : Fin 3 → V) (n s : ℕ) (v : Node V) : Prop :=
  v = ringAt true τ n s ∨ v = ringAt true τ n (s + 1) ∨ v = old (τ (res s)) ∨
    v = old (τ (res (s + 1)))

/-- Vertices of a cell of the fan of a disk. -/
def high₂ (τ : Fin 3 → V) (n s : ℕ) (v : Node V) : Prop :=
  v = ringAt true τ n s ∨ v = ringAt true τ n (s + 1) ∨ v = apex (τ 0) (τ 1) (τ 2)

variable {n : ℕ} [NeZero n]

omit [NeZero n] in
private theorem res_add (i : ℕ) (j : Fin 3) : res (3 * i + j) = j :=
  Fin.ext (by simp only [res]; omega)

omit [NeZero n] in
private theorem ring_l (b : Bool) (τ : Fin 3 → V) (i : Fin n) (j : Fin 3) :
    mid b (τ 0) (τ 1) (τ 2) i.val j = ringAt b τ n (3 * i.val + j.val) := by
  have h : (3 * i.val + j.val) / 3 % n = i.val := by
    rw [show (3 * i.val + j.val) / 3 = i.val by omega, Nat.mod_eq_of_lt i.isLt]
  rw [ringAt, res_add, h]

private theorem ring_u (b : Bool) (τ : Fin 3 → V) (i : Fin n) :
    mid b (τ 0) (τ 1) (τ 2) (i + 1 : Fin n).val 0 = ringAt b τ n (3 * i.val + 3) := by
  have h : (i + 1 : Fin n).val = (3 * i.val + 3) / 3 % n := by
    rw [Fin.val_add, Fin.val_one', Nat.add_mod_mod]
    congr 1
    omega
  have h' : res (3 * i.val + 3) = 0 := Fin.ext (by simp only [res, Fin.val_zero]; omega)
  rw [ringAt, h', h]

omit [NeZero n] in
private theorem eta (τ : Fin 3 → V) : ![τ 0, τ 1, τ 2] = τ := by
  funext k
  fin_cases k <;> rfl

private theorem cylinder_cells (hn : 4 ≤ n) (τ : Fin 3 → V) :
    Within (fun x y z ↦ ∃ s < 3 * n, (low₁ τ n s x ∧ low₁ τ n s y ∧ low₁ τ n s z) ∨
      (low₂ τ n s x ∧ low₂ τ n s y ∧ low₂ τ n s z))
      (total (cylinder (n := n) (τ 0) (τ 1) (τ 2))) := by
  rintro x y z ⟨i, h⟩
  have hi := i.isLt
  revert x y z
  change Within _ _
  have l₀ := ring_l false τ i 0
  have l₁ := ring_l false τ i 1
  have l₂ := ring_l false τ i 2
  have u := ring_u false τ i
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, add_zero] at l₀ l₁ l₂
  have r₀ : (0 : Fin 3) = res (3 * i.val) := (res_add i.val 0).symm
  have r₁ : (1 : Fin 3) = res (3 * i.val + 1) := (res_add i.val 1).symm
  have r₂ : (2 : Fin 3) = res (3 * i.val + 2) := (res_add i.val 2).symm
  have r₃ : (0 : Fin 3) = res (3 * i.val + 3) := (res_add (i.val + 1) 0).symm
  have strip : Within (fun x y z ↦ ∃ s < 3 * n, (low₁ τ n s x ∧ low₁ τ n s y ∧ low₁ τ n s z) ∨
      (low₂ τ n s x ∧ low₂ τ n s y ∧ low₂ τ n s z))
      (band (mid false (τ 0) (τ 1) (τ 2) i.val 0) (mid false (τ 0) (τ 1) (τ 2) i.val 1)
        (mid false (τ 0) (τ 1) (τ 2) i.val 2) (mid false (τ 0) (τ 1) (τ 2) (i + 1 : Fin n).val 0)
        (old (τ (lab n (3 * i.val)))) (old (τ (lab n (3 * i.val + 1))))
        (old (τ (lab n (3 * i.val + 2)))) (old (τ (lab n (3 * i.val + 3))))) := by
    rw [l₀, l₁, l₂, u]
    apply within_band
    · exact ⟨3 * i.val, by omega, Or.inl (by simp [low₁])⟩
    · exact ⟨3 * i.val, by omega, Or.inl (by simp [low₁])⟩
    · exact ⟨3 * i.val + 1, by omega, Or.inl (by simp [low₁])⟩
    · exact ⟨3 * i.val + 1, by omega, Or.inl (by simp [low₁])⟩
    · exact ⟨3 * i.val + 2, by omega, Or.inl (by simp [low₁])⟩
    · exact ⟨3 * i.val + 2, by omega, Or.inl (by simp [low₁])⟩
  have inner : Within (fun x y z ↦ ∃ s < 3 * n, (low₁ τ n s x ∧ low₁ τ n s y ∧ low₁ τ n s z) ∨
      (low₂ τ n s x ∧ low₂ τ n s y ∧ low₂ τ n s z))
      (band (mid false (τ 0) (τ 1) (τ 2) i.val 0) (mid false (τ 0) (τ 1) (τ 2) i.val 1)
        (mid false (τ 0) (τ 1) (τ 2) i.val 2) (mid false (τ 0) (τ 1) (τ 2) (i + 1 : Fin n).val 0)
        (core (τ 0) (τ 1) (τ 2) 0) (core (τ 0) (τ 1) (τ 2) 1)
        (core (τ 0) (τ 1) (τ 2) 2) (core (τ 0) (τ 1) (τ 2) 0)) := by
    rw [l₀, l₁, l₂, u]
    apply within_band
    · exact ⟨3 * i.val, by omega, Or.inr (by simp [low₂, ← r₀, ← r₁])⟩
    · exact ⟨3 * i.val, by omega, Or.inr (by simp [low₂, ← r₀, ← r₁])⟩
    · exact ⟨3 * i.val + 1, by omega, Or.inr (by simp [low₂, add_assoc, ← r₁, ← r₂])⟩
    · exact ⟨3 * i.val + 1, by omega, Or.inr (by simp [low₂, add_assoc, ← r₁, ← r₂])⟩
    · exact ⟨3 * i.val + 2, by omega, Or.inr (by simp [low₂, add_assoc, ← r₂, ← r₃])⟩
    · exact ⟨3 * i.val + 2, by omega, Or.inr (by simp [low₂, add_assoc, ← r₂, ← r₃])⟩
  simp only [cylinder, eta, add_zero]
  refine within_minus ?_ inner
  split
  · exact strip
  split
  · next h =>
    have h2 : lab n (3 * i.val) = 2 := by
      rcases lab_sector (i := i.val) hn with h' | h' | h' | h'
      · omega
      · omega
      · exact h'.2.1
      exact (h'.2.2.1 h).elim
    have ha : Within (fun x y z ↦ ∃ s < 3 * n,
        (low₁ τ n s x ∧ low₁ τ n s y ∧ low₁ τ n s z) ∨
        (low₂ τ n s x ∧ low₂ τ n s y ∧ low₂ τ n s z)) (atom (old (τ 2)) (old (τ 2)) (old (τ 2))) :=
      within_atom ⟨3 * i.val, by omega, Or.inl (by simp [low₁, h2])⟩
    exact within_minus (within_minus strip ha) ha
  exact within_minus strip
    (within_atom ⟨3 * i.val, by omega, Or.inl (by simp [low₁])⟩)

private theorem disk_cells (τ : Fin 3 → V) :
    Within (fun x y z ↦ ∃ s, (high₁ τ n s x ∧ high₁ τ n s y ∧ high₁ τ n s z) ∨
      (high₂ τ n s x ∧ high₂ τ n s y ∧ high₂ τ n s z))
      (total (disk (n := n) (τ 0) (τ 1) (τ 2))) := by
  rintro x y z ⟨i, h⟩
  revert x y z
  change Within _ _
  have l₀ := ring_l true τ i 0
  have l₁ := ring_l true τ i 1
  have l₂ := ring_l true τ i 2
  have u := ring_u true τ i
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, add_zero] at l₀ l₁ l₂
  have r₀ : (0 : Fin 3) = res (3 * i.val) := (res_add i.val 0).symm
  have r₁ : (1 : Fin 3) = res (3 * i.val + 1) := (res_add i.val 1).symm
  have r₂ : (2 : Fin 3) = res (3 * i.val + 2) := (res_add i.val 2).symm
  have r₃ : (0 : Fin 3) = res (3 * i.val + 3) := (res_add (i.val + 1) 0).symm
  simp only [disk, l₀, l₁, l₂, u]
  refine within_plus (within_band ?_ ?_ ?_ ?_ ?_ ?_)
    (within_minus (within_plus (within_atom ?_) (within_atom ?_)) (within_atom ?_))
  · exact ⟨3 * i.val, Or.inl (by simp [high₁, ← r₀, ← r₁])⟩
  · exact ⟨3 * i.val, Or.inl (by simp [high₁, ← r₀, ← r₁])⟩
  · exact ⟨3 * i.val + 1, Or.inl (by simp [high₁, add_assoc, ← r₁, ← r₂])⟩
  · exact ⟨3 * i.val + 1, Or.inl (by simp [high₁, add_assoc, ← r₁, ← r₂])⟩
  · exact ⟨3 * i.val + 2, Or.inl (by simp [high₁, add_assoc, ← r₂, ← r₃])⟩
  · exact ⟨3 * i.val + 2, Or.inl (by simp [high₁, add_assoc, ← r₂, ← r₃])⟩
  · exact ⟨3 * i.val, Or.inr (by simp [high₂])⟩
  · exact ⟨3 * i.val + 1, Or.inr (by simp [high₂, add_assoc])⟩
  · exact ⟨3 * i.val + 2, Or.inr (by simp [high₂, add_assoc])⟩

/-! ### Sides and rank functions -/

/-- True on the high side. -/
def side : Node (List V) → Bool
  | old t => decide (4 ≤ t.length)
  | mid h _ _ _ _ _ => h
  | apex _ _ _ => true
  | core _ _ _ _ => false

/-- Indicator of the old vertices of a rank. -/
def oa (B : ℕ) (k : Fin 3) : Node (List V) → ℝ
  | old t => if t.length + k.val = B then 1 else 0
  | _ => 0

/-- Indicator of the ring. -/
def mi (b : Bool) : Node (List V) → ℝ
  | mid h _ _ _ _ _ => if h = b then 1 else 0
  | _ => 0

/-- Indicator of the core corners. -/
def oc (k : Fin 3) : Node (List V) → ℝ
  | core _ _ _ j => if j = k then 1 else 0
  | _ => 0

/-- Half the position of a ring vertex. -/
noncomputable def rg (b : Bool) (m : ℕ) : Node (List V) → ℂ
  | mid h _ _ _ i j => if h = b then ((1 / 2 : ℝ) : ℂ) * rt m (3 * i + j.val) else 0
  | _ => 0

/-- Indicator of a side. -/
def sw (b : Bool) (v : Node (List V)) : ℝ := if side v = b then 1 else 0

end Node

attribute [local instance] Level.pos

/-- The cells of a supported simplex at a replacement, with the ranks of the flags. -/
private theorem Level.cells (D : Level) (s : List D.next.V) (hs : s ∈ D.next.S) :
    ∃ (τ τ' : Fin 3 → List D.V) (a a' : ℕ) (t : List D.V), t ∈ D.S ∧
      (∀ k, (τ k).length + k.val = 3 ∧ τ k ⊆ t) ∧ (∀ k, (τ' k).length + k.val = 6 ∧ τ' k ⊆ t) ∧
      a < 3 * (D.n * D.n) ∧
      ((∀ v ∈ s, Node.side v = false → Node.low₁ τ (D.n * D.n) a v) ∨
        ∀ v ∈ s, Node.side v = false → Node.low₂ τ (D.n * D.n) a v) ∧
      ((∀ v ∈ s, Node.side v = true → Node.high₁ τ' D.n a' v) ∨
        ∀ v ∈ s, Node.side v = true → Node.high₂ τ' D.n a' v) ∧
      ∀ v ∈ s, ∀ u ∈ D.toNext.p v, u ∈ t := by
  obtain ⟨a, b, c, d, e, f, ⟨t, ht, hf⟩, x, y, z, u, v, w, rfl, h, h'⟩ := hs
  have hsub := hf.sub
  have hlen := D.w.length t ht
  have hl : a.length = 6 ∧ b.length = 5 ∧ c.length = 4 ∧ d.length = 3 ∧ e.length = 2 ∧
      f.length = 1 := by
    obtain ⟨b, _, hb, _, h, hl⟩ := hf
    cases h
    obtain ⟨c, _, hc, _, h, hl⟩ := hl
    cases h
    obtain ⟨d, _, hd, _, h, hl⟩ := hl
    cases h
    obtain ⟨e, _, he, _, h, hl⟩ := hl
    cases h
    obtain ⟨f, _, hf, _, h, hl⟩ := hl
    cases h
    obtain ⟨g, _, _, _, h, _⟩ := hl
    cases h
    exact ⟨hlen, hb, hc, hd, he, hf⟩
  obtain ⟨la, lb, lc, ld, le, lf⟩ := hl
  let τ : Fin 3 → List D.V := ![d, e, f]
  let τ' : Fin 3 → List D.V := ![a, b, c]
  have hτ (k) : (τ k).length + k.val = 3 ∧ τ k ⊆ t := by
    fin_cases k
    · exact ⟨by simp [τ, ld], hsub d (by simp)⟩
    · exact ⟨by simp [τ, le], hsub e (by simp)⟩
    · exact ⟨by simp [τ, lf], hsub f (by simp)⟩
  have hτ' (k) : (τ' k).length + k.val = 6 ∧ τ' k ⊆ t := by
    fin_cases k
    · exact ⟨by simp [τ', la], hsub a (by simp)⟩
    · exact ⟨by simp [τ', lb], hsub b (by simp)⟩
    · exact ⟨by simp [τ', lc], hsub c (by simp)⟩
  have n4 : 4 ≤ D.n * D.n := by nlinarith [D.two]
  obtain ⟨p, hp, hlow⟩ := Node.cylinder_cells n4 τ u v w h'
  obtain ⟨q, hhigh⟩ := Node.disk_cells (n := D.n) τ' x y z h
  have so {t : List D.V} (h : t.length ≤ 3) : Node.side (Node.old t) = false := by
    simp only [Node.side, decide_eq_false_iff_not]
    omega
  have so' {t : List D.V} (h : 4 ≤ t.length) : Node.side (Node.old t) = true := by
    simpa only [Node.side, decide_eq_true_eq] using h
  have s₁ {g} (hg : Node.low₁ τ (D.n * D.n) p g) : Node.side g = false := by
    rcases hg with rfl | rfl | rfl | rfl
    · rfl
    · rfl
    · exact so (by have := (hτ (Node.lab (D.n * D.n) p)).1; omega)
    · exact so (by have := (hτ (Node.lab (D.n * D.n) (p + 1))).1; omega)
  have s₂ {g} (hg : Node.low₂ τ (D.n * D.n) p g) : Node.side g = false := by
    rcases hg with rfl | rfl | rfl | rfl <;> rfl
  have s₃ {g} (hg : Node.high₁ τ' D.n q g) : Node.side g = true := by
    rcases hg with rfl | rfl | rfl | rfl
    · rfl
    · rfl
    · exact so' (by have := (hτ' (Node.res q)).1; have := (Node.res q).isLt; omega)
    · exact so' (by have := (hτ' (Node.res (q + 1))).1; have := (Node.res (q + 1)).isLt; omega)
  have s₄ {g} (hg : Node.high₂ τ' D.n q g) : Node.side g = true := by
    rcases hg with rfl | rfl | rfl <;> rfl
  have sh : Node.side x = true ∧ Node.side y = true ∧ Node.side z = true :=
    hhigh.elim (fun h ↦ ⟨s₃ h.1, s₃ h.2.1, s₃ h.2.2⟩) fun h ↦ ⟨s₄ h.1, s₄ h.2.1, s₄ h.2.2⟩
  have sl : Node.side u = false ∧ Node.side v = false ∧ Node.side w = false :=
    hlow.elim (fun h ↦ ⟨s₁ h.1, s₁ h.2.1, s₁ h.2.2⟩) fun h ↦ ⟨s₂ h.1, s₂ h.2.1, s₂ h.2.2⟩
  refine ⟨τ, τ', p, q, t, ht, hτ, hτ', hp, ?_, ?_, ?_⟩
  · refine hlow.imp (fun h ↦ ?_) (fun h ↦ ?_) <;>
      simp [sh.1, sh.2.1, sh.2.2, sl.1, sl.2.1, sl.2.2, h.1, h.2.1, h.2.2]
  · refine hhigh.imp (fun h ↦ ?_) (fun h ↦ ?_) <;>
      simp [sh.1, sh.2.1, sh.2.2, sl.1, sl.2.1, sl.2.2, h.1, h.2.1, h.2.2]
  · have p₁ {g} (hg : Node.low₁ τ (D.n * D.n) p g) : Node.proj g ⊆ t := by
      rcases hg with rfl | rfl | rfl | rfl <;> exact (hτ _).2
    have p₂ {g} (hg : Node.low₂ τ (D.n * D.n) p g) : Node.proj g ⊆ t := by
      rcases hg with rfl | rfl | rfl | rfl <;> exact (hτ _).2
    have p₃ {g} (hg : Node.high₁ τ' D.n q g) : Node.proj g ⊆ t := by
      rcases hg with rfl | rfl | rfl | rfl <;> exact (hτ' _).2
    have p₄ {g} (hg : Node.high₂ τ' D.n q g) : Node.proj g ⊆ t := by
      rcases hg with rfl | rfl | rfl <;> exact (hτ' _).2
    have qh : Node.proj x ⊆ t ∧ Node.proj y ⊆ t ∧ Node.proj z ⊆ t :=
      hhigh.elim (fun h ↦ ⟨p₃ h.1, p₃ h.2.1, p₃ h.2.2⟩) fun h ↦ ⟨p₄ h.1, p₄ h.2.1, p₄ h.2.2⟩
    have ql : Node.proj u ⊆ t ∧ Node.proj v ⊆ t ∧ Node.proj w ⊆ t :=
      hlow.elim (fun h ↦ ⟨p₁ h.1, p₁ h.2.1, p₁ h.2.2⟩) fun h ↦ ⟨p₂ h.1, p₂ h.2.1, p₂ h.2.2⟩
    have hall : ∀ g ∈ [x, y, z, u, v, w], Node.proj g ⊆ t := by
      simp only [List.forall_mem_cons, List.not_mem_nil, IsEmpty.forall_iff, implies_true,
        and_true]
      exact ⟨qh.1, qh.2.1, qh.2.2, ql.1, ql.2.1, ql.2.2⟩
    exact fun g hg r hr ↦ hall g hg hr

end Cells

/-! ## Validity of the rank data from a partition of unity -/

section Data

open Node

variable {V ι : Type} [Fintype ι] {w : ι → ℝ} {nd : ι → Node (List V)} {τ : Fin 3 → List V}

/-- Normalised average. -/
noncomputable def av (w : ι → ℝ) (nd : ι → Node (List V)) (b : Bool)
    (φ : Node (List V) → ℝ) : ℝ :=
  (∑ v, w v * φ (nd v)) / ∑ v, w v * sw b (nd v)

/-- The ring point. -/
noncomputable def avr (w : ι → ℝ) (nd : ι → Node (List V)) (b : Bool) (m : ℕ) : ℂ :=
  (∑ v, (w v : ℂ) * rg b m (nd v)) / ((∑ v, w v * sw b (nd v) : ℝ) : ℂ)

private theorem av_nonneg (hw : ∀ v, 0 ≤ w v) {b} {φ : Node (List V) → ℝ} (h : ∀ v, 0 ≤ φ v) :
    0 ≤ av w nd b φ := by
  refine div_nonneg (Finset.sum_nonneg fun v _ ↦ mul_nonneg (hw v) (h _))
    (Finset.sum_nonneg fun v _ ↦ mul_nonneg (hw v) ?_)
  unfold sw
  split <;> norm_num

private theorem av_zero {b} {φ : Node (List V) → ℝ} (h : ∀ v, w v ≠ 0 → φ (nd v) = 0) :
    av w nd b φ = 0 := by
  unfold av
  rw [Finset.sum_eq_zero, zero_div]
  intro v _
  by_cases hv : w v = 0
  · rw [hv, zero_mul]
  rw [h v hv, mul_zero]

private theorem av_part {b} {φ : Fin 3 → Node (List V) → ℝ} {ψ : Node (List V) → ℝ}
    (hW : 0 < ∑ v, w v * sw b (nd v))
    (h : ∀ v, w v ≠ 0 → ∑ k, φ k (nd v) + ψ (nd v) = sw b (nd v)) :
    ∑ k, av w nd b (φ k) + av w nd b ψ = 1 := by
  unfold av
  rw [← Finset.sum_div, ← add_div, div_eq_one_iff_eq hW.ne', Finset.sum_comm,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun v _ ↦ ?_
  by_cases hv : w v = 0
  · simp [hv]
  rw [← h v hv, mul_add, Finset.mul_sum]

private theorem av_add {b} {φ ψ : Node (List V) → ℝ} :
    av w nd b (fun v ↦ φ v + ψ v) = av w nd b φ + av w nd b ψ := by
  unfold av
  simp only [mul_add, Finset.sum_add_distrib, add_div]

/-- The ring point lies on an edge of the ring. -/
private theorem avr_edge (hw : ∀ v, 0 ≤ w v) {b} {m n s : ℕ} (hm : m ≠ 0) (hd : m ∣ n)
    (hW : 0 < ∑ v, w v * sw b (nd v))
    (h : ∀ v, w v ≠ 0 → mi b (nd v) ≠ 0 → nd v = ringAt b τ n s ∨ nd v = ringAt b τ n (s + 1)) :
    ∃ b₁ b₂ : ℝ, 0 ≤ b₁ ∧ 0 ≤ b₂ ∧ b₁ + b₂ = av w nd b (mi b) / 2 ∧
      avr w nd b m = b₁ * rt m s + b₂ * rt m (s + 1) := by
  have ht (v) : ∃ c₁ c₂ : ℝ, 0 ≤ c₁ ∧ 0 ≤ c₂ ∧ c₁ + c₂ = w v * mi b (nd v) / 2 ∧
      (w v : ℂ) * rg b m (nd v) = c₁ * rt m s + c₂ * rt m (s + 1) := by
    by_cases hv : w v = 0
    · exact ⟨0, 0, le_rfl, le_rfl, by simp [hv], by simp [hv]⟩
    by_cases hv' : mi b (nd v) = 0
    · refine ⟨0, 0, le_rfl, le_rfl, by simp [hv'], ?_⟩
      have : rg b m (nd v) = 0 := by
        revert hv'
        cases nd v with
        | mid h _ _ _ _ _ =>
          by_cases h' : h = b
          · simp [mi, h']
          · simp [rg, h']
        | _ => exact fun _ ↦ rfl
      simp [this]
    have hr (s) : rg b m (ringAt b τ n s) = ((1 / 2 : ℝ) : ℂ) * rt m s := by
      simp only [ringAt, rg, ↓reduceIte, res, periodic hm hd]
    have hr' (s) : mi b (ringAt b τ n s) = 1 := by simp only [ringAt, mi, ↓reduceIte]
    rcases h v hv hv' with h | h
    · refine ⟨w v / 2, 0, div_nonneg (hw v) two_pos.le, le_rfl, ?_, ?_⟩
      · rw [h, hr']
        ring
      rw [h, hr]
      push_cast
      ring
    · refine ⟨0, w v / 2, le_rfl, div_nonneg (hw v) two_pos.le, ?_, ?_⟩
      · rw [h, hr']
        ring
      rw [h, hr]
      push_cast
      ring
  choose c₁ c₂ h₁ h₂ h₃ h₄ using ht
  refine ⟨(∑ v, c₁ v) / ∑ v, w v * sw b (nd v), (∑ v, c₂ v) / ∑ v, w v * sw b (nd v),
    div_nonneg (Finset.sum_nonneg fun v _ ↦ h₁ v) hW.le,
    div_nonneg (Finset.sum_nonneg fun v _ ↦ h₂ v) hW.le, ?_, ?_⟩
  · rw [← add_div, ← Finset.sum_add_distrib]
    simp only [h₃, av, ← Finset.sum_div]
    ring
  unfold avr
  simp only [h₄, Finset.sum_add_distrib, ← Finset.sum_mul]
  push_cast
  ring

/-- Rank data on the low side. -/
noncomputable def datX (w : ι → ℝ) (nd : ι → Node (List V)) (m : ℕ) : XD :=
  (fun k ↦ av w nd false (oa 3 k), avr w nd false m, fun k ↦ av w nd false (oc k))

/-- Rank data on the high side. -/
noncomputable def datY (w : ι → ℝ) (nd : ι → Node (List V)) (m : ℕ) : YD :=
  (fun k ↦ av w nd true (oa 6 k), avr w nd true m)

private theorem oa_nonneg (B k) (v : Node (List V)) : 0 ≤ oa B k v := by
  cases v <;> simp only [oa, le_refl]
  split <;> norm_num

private theorem oc_nonneg (k) (v : Node (List V)) : 0 ≤ oc k v := by
  cases v <;> simp only [oc, le_refl]
  split <;> norm_num

private theorem oa_old {B : ℕ} {t : List V} {r : Fin 3} (h : t.length + r.val = B) (k : Fin 3) :
    oa B k (old t) = if k = r then 1 else 0 := by
  simp only [oa]
  congr 1
  rw [Fin.ext_iff]
  exact propext ⟨fun h' ↦ by omega, fun h' ↦ by omega⟩

private theorem oa_side {k : Fin 3} {v : Node (List V)} (h : oa 3 k v ≠ 0) : side v = false := by
  cases v <;> simp only [oa, ne_eq, not_true_eq_false] at h
  simp only [side, decide_eq_false_iff_not]
  split at h
  · omega
  exact (h rfl).elim

private theorem oa_side' {k : Fin 3} {v : Node (List V)} (h : oa 6 k v ≠ 0) : side v = true := by
  cases v <;> simp only [oa, ne_eq, not_true_eq_false] at h
  simp only [side, decide_eq_true_eq]
  split at h
  · omega
  exact (h rfl).elim

private theorem mi_side {b} {v : Node (List V)} (h : mi b v ≠ 0) : side v = b := by
  cases v <;> simp only [mi, ne_eq, not_true_eq_false] at h
  simp only [side]
  by_contra hn
  simp [hn] at h

private theorem oc_side {k : Fin 3} {v : Node (List V)} (h : oc k v ≠ 0) : side v = false := by
  cases v <;> simp only [oc, ne_eq, not_true_eq_false] at h
  rfl

private theorem lab_thd {n s : ℕ} (hn : 4 ≤ n) (hs : s < 3 * n) :
    lab n s ≠ thd (s / n) ∧ lab n (s + 1) ≠ thd (s / n) := by
  have h₁ := Nat.div_add_mod s n
  have h₂ := Nat.mod_lt s (show 0 < n by omega)
  have h₃ : s / n < 3 := Nat.div_lt_of_lt_mul (by omega)
  generalize s / n = e at h₁ h₃ ⊢
  interval_cases e
  all_goals
    unfold lab
    refine ⟨?_, ?_⟩ <;> repeat' split
    all_goals first | decide | omega

private theorem low_valid (hw : ∀ v, 0 ≤ w v) (hW : 0 < ∑ v, w v * sw false (nd v))
    (hτ : ∀ k, (τ k).length + k.val = 3) {n s : ℕ} (hn : 4 ≤ n) (hs : s < 3 * n)
    (h : (∀ v, w v ≠ 0 → side (nd v) = false → low₁ τ n s (nd v)) ∨
      ∀ v, w v ≠ 0 → side (nd v) = false → low₂ τ n s (nd v)) :
    ValidX n (datX w nd n) := by
  have hn0 : n ≠ 0 := by omega
  have ha (k) := av_nonneg (nd := nd) (b := false) hw (oa_nonneg 3 k)
  have hc (k) := av_nonneg (nd := nd) (b := false) hw (oc_nonneg k)
  have ring {v} (hv : mi false (nd v) ≠ 0)
      (h : low₁ τ n s (nd v) ∨ low₂ τ n s (nd v)) :
      nd v = ringAt false τ n s ∨ nd v = ringAt false τ n (s + 1) := by
    rcases h with (h | h | h | h) | h | h | h | h
    all_goals first
      | exact Or.inl h
      | exact Or.inr h
      | exact (hv (by rw [h]; rfl)).elim
  obtain ⟨b₁, b₂, h₁, h₂, hb, hr⟩ := avr_edge (τ := τ) hw hn0 (dvd_refl n) hW fun v hv hv' ↦
    ring hv' (h.imp (fun h ↦ h v hv (mi_side hv')) fun h ↦ h v hv (mi_side hv'))
  have zero {v} (hs : side (nd v) ≠ false) :
      (∀ k, oa 3 k (nd v) = 0) ∧ mi false (nd v) = 0 ∧ (∀ k, oc k (nd v) = 0) ∧
        sw false (nd v) = 0 :=
    ⟨fun k ↦ by_contra fun h ↦ hs (oa_side h), by_contra fun h ↦ hs (mi_side h),
      fun k ↦ by_contra fun h ↦ hs (oc_side h), ite_eq_right hs⟩
  have hring (s) : (∀ k, oa 3 k (ringAt false τ n s) = 0) ∧ mi false (ringAt false τ n s) = 1 ∧
      ∀ k, oc k (ringAt false τ n s) = 0 := ⟨fun _ ↦ rfl, by simp [ringAt, mi], fun _ ↦ rfl⟩
  unfold datX
  rw [hr]
  rcases h with h | h
  · have hc0 (k) : av w nd false (oc k) = 0 := av_zero fun v hv ↦ by
      by_cases hs : side (nd v) = false
      swap
      · exact (zero hs).2.2.1 k
      rcases h v hv hs with h | h | h | h <;> rw [h] <;> rfl
    refine validX_outer hn0 ha hc0 h₁ h₂ hb (av_part hW fun v hv ↦ ?_) (Nat.div_mul_le_self s n)
      (by nlinarith [Nat.div_add_mod s n, Nat.mod_lt s (show 0 < n by omega)])
      (av_zero fun v hv ↦ ?_)
    · by_cases hs : side (nd v) = false
      swap
      · obtain ⟨z₁, z₂, _, z₃⟩ := zero hs
        simp [z₁, z₂, z₃]
      rw [show sw false (nd v) = 1 from ite_eq_left hs]
      rcases h v hv hs with h | h | h | h <;> rw [h]
      · simp [(hring s).1, (hring s).2.1]
      · simp [(hring (s + 1)).1, (hring (s + 1)).2.1]
      · simp [oa_old (hτ _), mi]
      · simp [oa_old (hτ _), mi]
    · by_cases hs' : side (nd v) = false
      swap
      · exact (zero hs').1 _
      obtain ⟨l₁, l₂⟩ := lab_thd hn hs
      rcases h v hv hs' with h | h | h | h <;> rw [h]
      · rfl
      · rfl
      · rw [oa_old (hτ _), ite_eq_right l₁.symm]
      · rw [oa_old (hτ _), ite_eq_right l₂.symm]
  · have ha0 (k) : av w nd false (oa 3 k) = 0 := av_zero fun v hv ↦ by
      by_cases hs : side (nd v) = false
      swap
      · exact (zero hs).1 k
      rcases h v hv hs with h | h | h | h <;> rw [h] <;> rfl
    refine validX_inner hn0 ha0 hc h₁ h₂ hb ?_ (av_zero fun v hv ↦ ?_)
    · rw [add_comm]
      refine av_part hW fun v hv ↦ ?_
      by_cases hs : side (nd v) = false
      swap
      · obtain ⟨_, z₂, z₁, z₃⟩ := zero hs
        simp [z₁, z₂, z₃]
      rw [show sw false (nd v) = 1 from ite_eq_left hs]
      rcases h v hv hs with h | h | h | h <;> rw [h]
      · simp [(hring s).2.2, (hring s).2.1]
      · simp [(hring (s + 1)).2.2, (hring (s + 1)).2.1]
      · simp [oc, mi]
      · simp [oc, mi]
    · by_cases hs' : side (nd v) = false
      swap
      · exact (zero hs').2.2.1 _
      have l₁ : res s ≠ thd s := fun h ↦ by
        have := congrArg Fin.val h
        simp only [res, thd] at this
        omega
      have l₂ : res (s + 1) ≠ thd s := fun h ↦ by
        have := congrArg Fin.val h
        simp only [res, thd] at this
        omega
      rcases h v hv hs' with h | h | h | h <;> rw [h]
      · rfl
      · rfl
      · simp only [oc, l₁, ite_false]
      · simp only [oc, l₂, ite_false]

/-- Indicator of the apex. -/
def ap : Node (List V) → ℝ
  | apex _ _ _ => 1
  | _ => 0

private theorem high_valid (hw : ∀ v, 0 ≤ w v) (hW : 0 < ∑ v, w v * sw true (nd v))
    (hτ : ∀ k, (τ k).length + k.val = 6) {m n s : ℕ} (hm : m ≠ 0) (hd : m ∣ n)
    (h : (∀ v, w v ≠ 0 → side (nd v) = true → high₁ τ n s (nd v)) ∨
      ∀ v, w v ≠ 0 → side (nd v) = true → high₂ τ n s (nd v)) :
    ValidY m (datY w nd m) := by
  have ha (k) := av_nonneg (nd := nd) (b := true) hw (oa_nonneg 6 k)
  have ring {v} (hv : mi true (nd v) ≠ 0)
      (h : high₁ τ n s (nd v) ∨ high₂ τ n s (nd v)) :
      nd v = ringAt true τ n s ∨ nd v = ringAt true τ n (s + 1) := by
    rcases h with (h | h | h | h) | h | h | h
    all_goals first
      | exact Or.inl h
      | exact Or.inr h
      | exact (hv (by rw [h]; rfl)).elim
  obtain ⟨b₁, b₂, h₁, h₂, hb, hr⟩ := avr_edge (τ := τ) hw hm hd hW fun v hv hv' ↦
    ring hv' (h.imp (fun h ↦ h v hv (mi_side hv')) fun h ↦ h v hv (mi_side hv'))
  have zero {v} (hs : side (nd v) ≠ true) :
      (∀ k, oa 6 k (nd v) = 0) ∧ mi true (nd v) = 0 ∧ ap (nd v) = 0 ∧ sw true (nd v) = 0 := by
    refine ⟨fun k ↦ by_contra fun h ↦ hs (oa_side' h), by_contra fun h ↦ hs (mi_side h),
      ?_, ite_eq_right hs⟩
    revert hs
    cases nd v <;> simp [side, ap]
  have hring (s) : (∀ k, oa 6 k (ringAt true τ n s) = 0) ∧ mi true (ringAt true τ n s) = 1 :=
    ⟨fun _ ↦ rfl, by simp [ringAt, mi]⟩
  unfold datY
  rw [hr]
  rcases h with h | h
  · refine validY_outer hm ha h₁ h₂ hb (av_part hW fun v hv ↦ ?_) (av_zero fun v hv ↦ ?_)
    · by_cases hs : side (nd v) = true
      swap
      · obtain ⟨z₁, z₂, _, z₃⟩ := zero hs
        simp [z₁, z₂, z₃]
      rw [show sw true (nd v) = 1 from ite_eq_left hs]
      rcases h v hv hs with h | h | h | h <;> rw [h]
      · simp [(hring s).1, (hring s).2]
      · simp [(hring (s + 1)).1, (hring (s + 1)).2]
      · simp [oa_old (hτ _), mi]
      · simp [oa_old (hτ _), mi]
    · by_cases hs' : side (nd v) = true
      swap
      · exact (zero hs').1 _
      have l₁ : res s ≠ thd s := fun h ↦ by
        have := congrArg Fin.val h
        simp only [res, thd] at this
        omega
      have l₂ : res (s + 1) ≠ thd s := fun h ↦ by
        have := congrArg Fin.val h
        simp only [res, thd] at this
        omega
      rcases h v hv hs' with h | h | h | h <;> rw [h]
      · rfl
      · rfl
      · rw [oa_old (hτ _), ite_eq_right l₁.symm]
      · rw [oa_old (hτ _), ite_eq_right l₂.symm]
  · have ha0 (k) : av w nd true (oa 6 k) = 0 := av_zero fun v hv ↦ by
      by_cases hs : side (nd v) = true
      swap
      · exact (zero hs).1 k
      rcases h v hv hs with h | h | h <;> rw [h] <;> rfl
    refine validY_inner hm ha0 h₁ h₂ hb ?_
    have hp := av_part (φ := fun k ↦ oa 6 k) (ψ := fun v ↦ mi true v + ap v) hW fun v hv ↦ by
      by_cases hs : side (nd v) = true
      swap
      · obtain ⟨z₁, z₂, z₄, z₃⟩ := zero hs
        simp [z₁, z₂, z₃, z₄]
      rw [show sw true (nd v) = 1 from ite_eq_left hs]
      rcases h v hv hs with h | h | h <;> rw [h]
      · simp [ap, ringAt, mi, oa]
      · simp [ap, ringAt, mi, oa]
      · simp [oa, mi, ap]
    rw [av_add] at hp
    have := Finset.sum_nonneg fun k (_ : k ∈ Finset.univ) ↦ ha k
    have := av_nonneg (nd := nd) (b := true) hw (φ := ap) fun v ↦ by cases v <;> simp [ap]
    linarith

end Data

/-! ## The approximation step -/

section Step

/-- Interpolation over the staircase triangulation. -/
noncomputable def mix (m : ℕ) (x : XD) (y : YD) (c : Fin 3 → Fin 3 → ℝ) : ℝ :=
  ∑ k, ∑ l, st (pp m x y) (qq m x y) k l * c k l

private theorem mix_congr {m : ℕ} {x : XD} {y : YD} (hx : ValidX m x) (hy : ValidY m y)
    {c c' : Fin 3 → Fin 3 → ℝ} (h : ∀ k l, pp m x y k ≠ 0 → qq m x y l ≠ 0 → c k l = c' k l) :
    mix m x y c = mix m x y c' := by
  obtain ⟨h₁, _, h₂, _⟩ := push_mem hx hy
  refine Finset.sum_congr rfl fun k _ ↦ Finset.sum_congr rfl fun l _ ↦ ?_
  by_cases hs : st (pp m x y) (qq m x y) k l = 0
  · rw [hs, zero_mul, zero_mul]
  obtain ⟨h₃, h₄, _⟩ := st_supp h₁ h₂ hs
  rw [h k l h₃ h₄]

private theorem mix_cont (m : ℕ) (c : Fin 3 → Fin 3 → ℝ) :
    ContinuousOn (fun z : XD × YD ↦ mix m z.1 z.2 c) {z | ValidX m z.1 ∧ ValidY m z.2} := by
  unfold mix
  refine continuousOn_finsetSum _ fun k _ ↦ continuousOn_finsetSum _ fun l _ ↦ ?_
  refine ContinuousOn.mul (f := fun z : XD × YD ↦ st (pp m z.1 z.2) (qq m z.1 z.2) k l)
    (g := fun _ ↦ c k l) ?_ continuousOn_const
  exact (st_cont k l).comp_continuousOn (f := fun z : XD × YD ↦ (pp m z.1 z.2, qq m z.1 z.2))
    ((continuousOn_pi.mpr (pp_cont m)).prodMk (continuousOn_pi.mpr (qq_cont m)))

private theorem mix_near {m : ℕ} {x : XD} {y : YD} (hx : ValidX m x) (hy : ValidY m y)
    {c : Fin 3 → Fin 3 → ℝ} {r δ : ℝ} (h : ∀ k l, |c k l - r| ≤ δ) :
    |mix m x y c - r| ≤ δ := by
  obtain ⟨h₁, h₁', h₂, h₂', _⟩ := push_mem hx hy
  have hs := st_sum h₁ h₁' h₂'
  have he : mix m x y c - r = ∑ k, ∑ l, st (pp m x y) (qq m x y) k l * (c k l - r) := by
    simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hs, one_mul, mix]
  rw [he]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  calc _ ≤ ∑ k, ∑ l, st (pp m x y) (qq m x y) k l * δ := by
        refine Finset.sum_le_sum fun k _ ↦ (Finset.abs_sum_le_sum_abs _ _).trans
          (Finset.sum_le_sum fun l _ ↦ ?_)
        rw [abs_mul, abs_of_nonneg (st_nonneg h₂ k l)]
        exact mul_le_mul_of_nonneg_left (h k l) (st_nonneg h₂ k l)
    _ = δ := by simp only [← Finset.sum_mul, hs, one_mul]

/-- Local triangles covering a closed part of the space, with continuous rank data. -/
structure Chart (X : Type) [TopologicalSpace X] (D : Type) [TopologicalSpace D]
    (valid : D → Prop) (out : D → Fin 3 → ℝ) (E : Set X) where
  /-- Vertices of the triangles. -/
  Λ : Type
  /-- Finiteness. -/
  fin : Finite Λ
  /-- A triangle at each point. -/
  T : X → Fin 3 → Λ
  /-- Triangles are nondegenerate. -/
  inj : ∀ x ∈ E, Function.Injective (T x)
  /-- Rank data. -/
  dat : X → D
  /-- Continuity. -/
  cont : ContinuousOn dat E
  /-- The data are valid. -/
  ok : ∀ x ∈ E, valid (dat x)
  /-- Sample points of the vertices. -/
  pt : Λ → X
  /-- The closed set where a triangle may be used. -/
  F : (Fin 3 → Λ) → Set X
  /-- Closedness. -/
  closed : ∀ τ, IsClosed (F τ)
  /-- The chosen triangle may be used. -/
  mem : ∀ x ∈ E, x ∈ F (T x)
  /-- Two triangles in use at a point share the vertices carrying weight. -/
  glue : ∀ τ, ∀ x ∈ E, x ∈ F τ → ∀ k, T x k = τ k ∨
    (∑ i, out (dat x) i = 1 ∧ out (dat x) k = 0)

/-- A cut-off, zero up to 1/3 and one from 1/2. -/
noncomputable def cut (s : ℝ) : ℝ := max 0 (min 1 (6 * s - 2))

private theorem cut_cont : Continuous cut := by unfold cut; fun_prop

private theorem cut_mem (s : ℝ) : 0 ≤ cut s ∧ cut s ≤ 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

private theorem cut_zero {s : ℝ} (h : s ≤ 1 / 3) : cut s = 0 :=
  max_eq_left ((min_le_right _ _).trans (by linarith))

private theorem cut_one {s : ℝ} (h : 1 / 2 ≤ s) : cut s = 1 := by
  unfold cut
  rw [min_eq_left (by linarith), max_eq_right zero_le_one]

variable {X : Type} [TopologicalSpace X] {m : ℕ}

private theorem low_cont (hm : m ≠ 0) (L : C(X, ℝ))
    (lc : Chart X XD (ValidX m) Prod.fst {x | 1 / 3 ≤ L x}) (c : lc.Λ → Fin 3 → ℝ) :
    ContinuousOn (fun z : X × YD ↦ cut (L z.1) * mix m (lc.dat z.1) z.2
      fun k l ↦ c (lc.T z.1 k) l) (univ ×ˢ {y | ValidY m y}) := by
  have := lc.fin
  let Y : Set YD := {y | ValidY m y}
  have hY : IsClosed Y := (validY_compact m).isClosed
  let E : Set X := {x | 1 / 3 ≤ L x}
  have hE : IsClosed E := isClosed_le continuous_const L.continuous
  let G (i : Option (Fin 3 → lc.Λ)) : Set (X × YD) :=
    i.elim ({x | L x ≤ 1 / 3} ×ˢ Y) fun τ ↦ (E ∩ lc.F τ) ×ˢ Y
  have hG : univ ×ˢ Y ⊆ ⋃ i, G i := by
    rintro ⟨x, y⟩ ⟨_, hy⟩
    rcases le_total (L x) (1 / 3) with h | h
    · exact mem_iUnion.mpr ⟨none, h, hy⟩
    exact mem_iUnion.mpr ⟨some (lc.T x), ⟨h, lc.mem x h⟩, hy⟩
  refine ContinuousOn.mono ?_ hG
  apply (locallyFinite_of_finite G).continuousOn_iUnion
  · rintro (_ | τ)
    · exact (isClosed_le L.continuous continuous_const).prod hY
    exact (hE.inter (lc.closed τ)).prod hY
  rintro (_ | τ)
  · refine (continuousOn_const (c := (0 : ℝ))).congr fun z hz ↦ ?_
    rw [cut_zero hz.1, zero_mul]
  have hc : ContinuousOn (fun z : X × YD ↦ cut (L z.1) * mix m (lc.dat z.1) z.2
      fun k l ↦ c (τ k) l) (G (some τ)) := by
    refine ContinuousOn.mul (cut_cont.comp (L.continuous.comp continuous_fst)).continuousOn ?_
    refine (mix_cont m fun k l ↦ c (τ k) l).comp (g := fun z : XD × YD ↦ mix m z.1 z.2 _)
      (f := fun z : X × YD ↦ (lc.dat z.1, z.2)) ?_ ?_
    · have hd : ContinuousOn (fun z : X × YD ↦ lc.dat z.1) (G (some τ)) :=
        lc.cont.comp continuous_fst.continuousOn fun z hz ↦ hz.1.1
      exact hd.prodMk continuous_snd.continuousOn
    exact fun z hz ↦ ⟨lc.ok _ hz.1.1, hz.2⟩
  refine hc.congr fun z hz ↦ ?_
  have hv := lc.ok _ hz.1.1
  simp only
  rw [mix_congr hv hz.2 fun k l hk _ ↦ ?_]
  rcases lc.glue τ z.1 hz.1.1 hz.1.2 k with h | ⟨h, h'⟩
  · rw [h]
  rw [push_left hm hv hz.2 h] at hk
  exact (hk h').elim

private theorem high_cont (hm : m ≠ 0) (L L' : C(X, ℝ)) {N : Type}
    (lc : Chart X XD (ValidX m) Prod.fst {x | 1 / 3 ≤ L x})
    (hc : Chart X YD (ValidY m) Prod.fst {x | 1 / 3 ≤ 1 - L' x})
    (c : lc.Λ → Fin 3 → N → ℝ) (ν : hc.Λ → N) :
    Continuous fun z : X × X ↦ cut (1 - L' z.2) * (cut (L z.1) *
      mix m (lc.dat z.1) (hc.dat z.2) fun k l ↦ c (lc.T z.1 k) l (ν (hc.T z.2 l))) := by
  have := hc.fin
  let E : Set X := {x | 1 / 3 ≤ 1 - L' x}
  have hL : Continuous fun x ↦ 1 - L' x := continuous_const.sub L'.continuous
  have hE : IsClosed E := isClosed_le continuous_const hL
  let G (i : Option (Fin 3 → hc.Λ)) : Set (X × X) :=
    i.elim (univ ×ˢ {x | 1 - L' x ≤ 1 / 3}) fun τ ↦ univ ×ˢ (E ∩ hc.F τ)
  have hG : (univ : Set (X × X)) ⊆ ⋃ i, G i := by
    rintro ⟨x, y⟩ _
    rcases le_total (1 - L' y) (1 / 3) with h | h
    · exact mem_iUnion.mpr ⟨none, trivial, h⟩
    exact mem_iUnion.mpr ⟨some (hc.T y), trivial, h, hc.mem y h⟩
  rw [← continuousOn_univ]
  refine ContinuousOn.mono ?_ hG
  apply (locallyFinite_of_finite G).continuousOn_iUnion
  · rintro (_ | τ)
    · exact isClosed_univ.prod (isClosed_le hL continuous_const)
    exact isClosed_univ.prod (hE.inter (hc.closed τ))
  rintro (_ | τ)
  · refine (continuousOn_const (c := (0 : ℝ))).congr fun z hz ↦ ?_
    simp only
    rw [cut_zero hz.2, zero_mul]
  have h : ContinuousOn (fun z : X × X ↦ cut (1 - L' z.2) * (cut (L z.1) *
      mix m (lc.dat z.1) (hc.dat z.2) fun k l ↦ c (lc.T z.1 k) l (ν (τ l)))) (G (some τ)) := by
    refine ContinuousOn.mul (cut_cont.comp (hL.comp continuous_snd)).continuousOn ?_
    refine (low_cont hm L lc fun s l ↦ c s l (ν (τ l))).comp
      (f := fun z : X × X ↦ (z.1, hc.dat z.2)) ?_ ?_
    · have hd : ContinuousOn (fun z : X × X ↦ hc.dat z.2) (G (some τ)) :=
        hc.cont.comp continuous_snd.continuousOn fun z hz ↦ hz.2.1
      exact continuous_fst.continuousOn.prodMk hd
    exact fun z hz ↦ ⟨trivial, hc.ok _ hz.2.1⟩
  refine h.congr fun z hz ↦ ?_
  simp only
  by_cases hx : 1 / 3 ≤ L z.1
  swap
  · rw [cut_zero (s := L z.1) (by linarith), zero_mul, zero_mul]
  have hv := lc.ok _ hx
  have hv' := hc.ok _ hz.2.1
  rw [mix_congr hv hv' fun k l _ hl ↦ ?_]
  rcases hc.glue τ z.2 hz.2.1 hz.2.2 l with h | ⟨h, h'⟩
  · rw [h]
  rw [push_right hv hv' h l hm] at hl
  exact (hl h').elim

end Step

section Step2

variable {X : Type} [MetricSpace X] [CompactSpace X]

/-- Charts on a decreasing family of scales. A low chart is compatible with the
high charts at every later level, for the same power map. -/
structure System (X : Type) [MetricSpace X] where
  /-- Low weights. -/
  L : ℕ → C(X, ℝ)
  /-- Degrees. -/
  m : ℕ → ℕ
  /-- Nonzero degrees. -/
  ne : ∀ i, m i ≠ 0
  /-- Low charts. -/
  low : ∀ i, Chart X XD (ValidX (m i)) Prod.fst {x | 1 / 3 ≤ L i x}
  /-- High charts. -/
  high : ∀ i j, i < j → Chart X YD (ValidY (m i)) Prod.fst {x | 1 / 3 ≤ 1 - L j x}
  /-- Low charts become fine. -/
  finel : ∀ ρ : ℝ, 0 < ρ → ∀ᶠ i in atTop, ∀ x, 1 / 3 ≤ L i x →
    ∀ r, dist x ((low i).pt ((low i).T x r)) < ρ
  /-- High charts become fine. -/
  fineh : ∀ ρ : ℝ, 0 < ρ → ∀ᶠ j in atTop, ∀ i (h : i < j), ∀ x, 1 / 3 ≤ 1 - L j x →
    ∀ r, dist x ((high i j h).pt ((high i j h).T x r)) < ρ
  /-- A point staying low. -/
  p : X
  /-- A point staying high. -/
  q : X
  /-- Low anchor. -/
  hp : ∀ i, 1 / 2 < L i p
  /-- High anchor. -/
  hq : ∀ i, L i q ≤ 1 / 2

/-- Finitely many coordinates vary little in the first variable at the given level. -/
def Inv (s : System X) (i : ℕ) (f : ℕ → C(X × X, ℝ)) (ε : ℝ) (F : Finset ℕ) : Prop :=
  ∀ x, 1 / 3 ≤ s.L i x → ∀ r y, ∀ u ∈ F,
    |f u (x, y) - f u ((s.low i).pt ((s.low i).T x r), y)| ≤ ε / 8

private theorem unif {ι K : Type} [PseudoMetricSpace K] (F : Finset ι) {S : Set K}
    (hS : IsCompact S) (g : ι → K → ℝ) (hg : ∀ u ∈ F, ContinuousOn (g u) S) {δ : ℝ} (hδ : 0 < δ) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ x ∈ S, ∀ y ∈ S, dist x y < ρ → ∀ u ∈ F, |g u x - g u y| ≤ δ := by
  have h : ContinuousOn (fun x (u : F) ↦ g u.val x) S :=
    continuousOn_pi.mpr fun u ↦ hg _ u.property
  obtain ⟨ρ, hρ, h'⟩ := Metric.uniformContinuousOn_iff.mp
    (hS.uniformContinuousOn_of_continuous h) δ hδ
  refine ⟨ρ, hρ, fun x hx y hy hd u hu ↦ ?_⟩
  exact ((dist_pi_lt_iff hδ).mp (h' x hx y hy hd) ⟨u, hu⟩).le

private theorem advance (s : System X) (i : ℕ) (f : ℕ → C(X × X, ℝ)) {ε : ℝ} (hε : 0 < ε)
    (F F' : Finset ℕ) (hf : Inv s i f ε F) (Q : Finset ((Fin 4 → ℕ) × (Fin 4 → ℚ)))
    (hQ : ∀ c ∈ Q, Function.Injective c.1 ∧ ∀ r, c.1 r ∈ F) :
    ∃ j, i < j ∧ ∃ (f' : ℕ → C(X × X, ℝ)) (ε' : ℝ), 0 < ε' ∧ ε' ≤ ε / 2 ∧
      (∀ u ∉ F, f' u = f u) ∧ (∀ u, dist (f' u) (f u) ≤ ε / 2) ∧
      (∀ x y, 1 / 2 < s.L i x → s.L j y ≤ 1 / 2 → ∀ c ∈ Q, ∃ r,
        ε' < |f' (c.1 r) (x, y) - c.2 r|) ∧ Inv s j f' ε' F' := by
  classical
  let lc := s.low i
  let m := s.m i
  have hm : m ≠ 0 := s.ne i
  have := lc.fin
  -- a net in the second variable
  obtain ⟨ρ₁, hρ₁, h₁⟩ := unif F (isCompact_univ (X := X × X)) (fun u ↦ f u)
    (fun u _ ↦ (f u).continuous.continuousOn) (show 0 < ε / 16 by positivity)
  obtain ⟨t, -, ht, hcov⟩ := Metric.finite_approx_of_totallyBounded
    (isCompact_univ (X := X)).totallyBounded ρ₁ hρ₁
  have : Finite t := ht
  let := Fintype.ofFinite (Fin 3 → t)
  have hν (y : X) : ∃ z : t, dist y z < ρ₁ := by
    obtain ⟨z, hz, hy⟩ := mem_iUnion₂.mp (hcov (mem_univ y))
    exact ⟨⟨z, hz⟩, hy⟩
  choose ν hν using hν
  -- a generic palette
  obtain ⟨C, hC, η, hη, hC'⟩ := generic
    (fun (p : lc.Λ × Fin 3 × t) u ↦ f u (lc.pt p.1, p.2.2)) F
    (show 0 < ε / 16 by positivity) Q fun c hc ↦ (hQ c hc).1
  let ε' := min (ε / 2) η
  have hε' : 0 < ε' := lt_min (by positivity) hη
  -- a modulus of continuity valid for all later levels
  let Y : Set YD := {y | ValidY m y}
  obtain ⟨ρ₂, hρ₂, h₂⟩ := unif ((Finset.univ : Finset (Fin 3 → t)) ×ˢ F')
    (isCompact_univ.prod (validY_compact m))
    (fun (q : (Fin 3 → t) × ℕ) (z : X × YD) ↦ cut (s.L i z.1) * mix m (lc.dat z.1) z.2
      fun k l ↦ C (lc.T z.1 k, l, q.1 l) q.2)
    (fun q _ ↦ low_cont hm (s.L i) lc fun a l ↦ C (a, l, q.1 l) q.2)
    (show 0 < ε' / 24 by positivity)
  obtain ⟨ρ₃, hρ₃, h₃⟩ := unif F' (isCompact_univ (X := X × X)) (fun u ↦ f u)
    (fun u _ ↦ (f u).continuous.continuousOn) (show 0 < ε' / 24 by positivity)
  obtain ⟨ρ₄, hρ₄, h₄⟩ := unif F' (isCompact_univ (X := X × X))
    (fun u z ↦ cut (s.L i z.1) * f u z)
    (fun u _ ↦ ((cut_cont.comp ((s.L i).continuous.comp continuous_fst)).mul
      (f u).continuous).continuousOn) (show 0 < ε' / 24 by positivity)
  -- choose the next level
  obtain ⟨j, hij, hl₂, hl₃, hl₄, hh⟩ := ((eventually_gt_atTop i).and ((s.finel ρ₂ hρ₂).and
    ((s.finel ρ₃ hρ₃).and ((s.finel ρ₄ hρ₄).and (s.fineh ρ₁ hρ₁))))).exists
  let hc := s.high i j hij
  let χ (y : X) (l : Fin 3) : t := ν (hc.pt (hc.T y l))
  let α (x : X) := cut (s.L i x)
  let β (y : X) := cut (1 - s.L j y)
  let g (u : ℕ) (x y : X) := mix m (lc.dat x) (hc.dat y) fun k l ↦ C (lc.T x k, l, χ y l) u
  have hβ : Continuous β := cut_cont.comp (continuous_const.sub (s.L j).continuous)
  have hα : Continuous α := cut_cont.comp (s.L i).continuous
  let f' (u : ℕ) : C(X × X, ℝ) := if u ∈ F then
    ⟨fun z ↦ f u z - β z.2 * (α z.1 * f u z) + β z.2 * (α z.1 * g u z.1 z.2),
      (((f u).continuous.sub ((hβ.comp continuous_snd).mul
        ((hα.comp continuous_fst).mul (f u).continuous)))).add
        (high_cont hm (s.L i) (s.L j) lc hc (fun a l b ↦ C (a, l, b) u)
          fun a ↦ ν (hc.pt a))⟩ else f u
  have hf' {u} (hu : u ∈ F) (x y) : f' u (x, y) =
      f u (x, y) - β y * (α x * f u (x, y)) + β y * (α x * g u x y) := by
    simp only [f', hu, ite_true]
    rfl
  have hn {u} (hu : u ∉ F) : f' u = f u := by simp only [f', hu, ite_false]
  -- the interpolation is close to the given function
  have hnear {u} (hu : u ∈ F) {x y} (hx : 1 / 3 ≤ s.L i x) (hy : 1 / 3 ≤ 1 - s.L j y) :
      |g u x y - f u (x, y)| ≤ ε / 2 := by
    refine mix_near (lc.ok x hx) (hc.ok y hy) fun k l ↦ ?_
    have e₁ := hC (lc.T x k, l, χ y l) u hu
    have e₂ := h₁ (lc.pt (lc.T x k), hc.pt (hc.T y l)) trivial
      (lc.pt (lc.T x k), (χ y l : X)) trivial (by
        rw [Prod.dist_eq, dist_self]
        exact max_lt hρ₁ (hν _)) u hu
    have e₃ := h₁ (lc.pt (lc.T x k), y) trivial (lc.pt (lc.T x k), hc.pt (hc.T y l)) trivial (by
        rw [Prod.dist_eq, dist_self]
        exact max_lt hρ₁ (hh i hij y hy l)) u hu
    have e₄ := hf x hx k y u hu
    rw [abs_le] at e₁ e₂ e₃ e₄ ⊢
    constructor <;> linarith [e₁.1, e₁.2, e₂.1, e₂.2, e₃.1, e₃.2, e₄.1, e₄.2]
  refine ⟨j, hij, f', ε', hε', min_le_left _ _, fun u hu ↦ hn hu, fun u ↦ ?_, ?_, ?_⟩
  · by_cases hu : u ∈ F
    swap
    · rw [hn hu, dist_self]
      positivity
    refine (ContinuousMap.dist_le (by positivity)).mpr fun ⟨x, y⟩ ↦ ?_
    rw [Real.dist_eq, hf' hu]
    have he : f u (x, y) - β y * (α x * f u (x, y)) + β y * (α x * g u x y) - f u (x, y) =
        β y * (α x * (g u x y - f u (x, y))) := by ring
    rw [he]
    by_cases hx : 1 / 3 ≤ s.L i x
    swap
    · rw [show α x = 0 from cut_zero (by linarith), zero_mul, mul_zero, abs_zero]
      positivity
    by_cases hy : 1 / 3 ≤ 1 - s.L j y
    swap
    · rw [show β y = 0 from cut_zero (by linarith), zero_mul, abs_zero]
      positivity
    obtain ⟨a₀, a₁⟩ : 0 ≤ α x ∧ α x ≤ 1 := cut_mem _
    obtain ⟨b₀, b₁⟩ : 0 ≤ β y ∧ β y ≤ 1 := cut_mem _
    rw [abs_mul, abs_mul, abs_of_nonneg a₀, abs_of_nonneg b₀]
    have h := hnear hu hx hy
    have h0 := abs_nonneg (g u x y - f u (x, y))
    calc _ ≤ 1 * (1 * |g u x y - f u (x, y)|) := by gcongr
      _ ≤ _ := by simpa using h
  · intro x y hx hy c hcQ
    have hx' : 1 / 3 ≤ s.L i x := by linarith
    have hy' : 1 / 3 ≤ 1 - s.L j y := by linarith
    have hvx := lc.ok x hx'
    have hvy := hc.ok y hy'
    obtain ⟨p₁, p₂, p₃, p₄, p₅⟩ := push_mem hvx hvy
    obtain ⟨J, hJ, hJ'⟩ := st_card p₁ p₃ p₅
    let e₀ := (J.equivFinOfCardEq hJ).symm
    let w (a : Fin 4) := st (pp m (lc.dat x) (hc.dat y)) (qq m (lc.dat x) (hc.dat y))
      (e₀ a).val.1 (e₀ a).val.2
    have sum (h : Fin 3 × Fin 3 → ℝ)
        (hz : ∀ k l, st (pp m (lc.dat x) (hc.dat y)) (qq m (lc.dat x) (hc.dat y)) k l = 0 →
          h (k, l) = 0) : ∑ a, h (e₀ a).val = ∑ k, ∑ l, h (k, l) := by
      rw [Equiv.sum_comp e₀ (fun a : J ↦ h a.val), Finset.sum_coe_sort J h,
        ← Fintype.sum_prod_type']
      refine Finset.sum_subset (Finset.subset_univ _) fun a _ ha ↦ hz _ _ ?_
      by_contra hn
      exact ha (hJ' _ _ hn)
    obtain ⟨r, hr⟩ := hC' c hcQ
      (fun a ↦ (lc.T x (e₀ a).val.1, (e₀ a).val.2, χ y (e₀ a).val.2)) (by
        intro a b hab
        simp only [Prod.mk.injEq] at hab
        exact e₀.injective (Subtype.ext (Prod.ext (lc.inj x hx' hab.1) hab.2.1)))
      w (fun a ↦ st_nonneg p₃ _ _)
      ((sum (fun a ↦ st (pp m (lc.dat x) (hc.dat y)) (qq m (lc.dat x) (hc.dat y)) a.1 a.2)
        fun _ _ h ↦ h).trans (st_sum p₁ p₂ p₄))
    refine ⟨r, (min_le_right _ _).trans_lt ?_⟩
    have hs := sum (fun a ↦ st (pp m (lc.dat x) (hc.dat y)) (qq m (lc.dat x) (hc.dat y)) a.1 a.2 *
      C (lc.T x a.1, a.2, χ y a.2) (c.1 r)) fun k l h ↦ by simp only [h, zero_mul]
    rw [hs] at hr
    rw [hf' ((hQ c hcQ).2 r), show α x = 1 from cut_one hx.le,
      show β y = 1 from cut_one (by linarith)]
    simp only [one_mul, sub_self, zero_add]
    exact hr
  · intro x hx r y u hu
    let x' := (s.low j).pt ((s.low j).T x r)
    change |f' u (x, y) - f' u (x', y)| ≤ ε' / 8
    have hd {ρ : ℝ} (hρ : 0 < ρ) (h : dist x x' < ρ) : dist (x, y) (x', y) < ρ := by
      rw [Prod.dist_eq, dist_self]
      exact max_lt h hρ
    have e₁ := h₃ (x, y) trivial (x', y) trivial (hd hρ₃ (hl₃ x hx r)) u hu
    by_cases hF : u ∈ F
    swap
    · rw [hn hF]
      exact e₁.trans (by linarith)
    have e₂ := h₄ (x, y) trivial (x', y) trivial (hd hρ₄ (hl₄ x hx r)) u hu
    rw [hf' hF, hf' hF]
    obtain ⟨b₀, b₁⟩ : 0 ≤ β y ∧ β y ≤ 1 := cut_mem _
    by_cases hy : 1 / 3 ≤ 1 - s.L j y
    swap
    · rw [show β y = 0 from cut_zero (by linarith)]
      simp only [zero_mul, sub_zero, add_zero]
      exact e₁.trans (by linarith)
    have e₃ := h₂ (x, hc.dat y) ⟨trivial, hc.ok y hy⟩ (x', hc.dat y) ⟨trivial, hc.ok y hy⟩ (by
      rw [Prod.dist_eq, dist_self]
      exact max_lt (hl₂ x hx r) hρ₂) (χ y, u) (by simp [hu])
    change |α x * g u x y - α x' * g u x' y| ≤ _ at e₃
    change |α x * f u (x, y) - α x' * f u (x', y)| ≤ _ at e₂
    have he : f u (x, y) - β y * (α x * f u (x, y)) + β y * (α x * g u x y) -
        (f u (x', y) - β y * (α x' * f u (x', y)) + β y * (α x' * g u x' y)) =
        (f u (x, y) - f u (x', y)) - β y * (α x * f u (x, y) - α x' * f u (x', y)) +
          β y * (α x * g u x y - α x' * g u x' y) := by ring
    rw [he]
    have k₂ : |β y * (α x * f u (x, y) - α x' * f u (x', y))| ≤ ε' / 24 := by
      rw [abs_mul, abs_of_nonneg b₀]
      exact (mul_le_of_le_one_left (abs_nonneg _) b₁).trans e₂
    have k₃ : |β y * (α x * g u x y - α x' * g u x' y)| ≤ ε' / 24 := by
      rw [abs_mul, abs_of_nonneg b₀]
      exact (mul_le_of_le_one_left (abs_nonneg _) b₁).trans e₃
    rw [abs_le] at e₁ k₂ k₃ ⊢
    constructor <;> linarith [e₁.1, e₁.2, k₂.1, k₂.2, k₃.1, k₃.2]

end Step2

/-! ## The limit -/

section Limit

variable {X : Type} [MetricSpace X] [CompactSpace X]

private theorem close_limit {Y : Type} [MetricSpace Y] [CompleteSpace Y]
    (u : ℕ → Y) {ε : ℕ → ℝ} (hp : ∀ k, 0 ≤ ε k) (he : Tendsto ε atTop (𝓝 0))
    (hu : ∀ k, dist (u (k + 1)) (u k) ≤ ε k - ε (k + 1)) :
    ∃ y : Y, ∀ k, dist y (u k) ≤ ε k := by
  have h (k m : ℕ) (hm : k ≤ m) : dist (u m) (u k) ≤ ε k - ε m := by
    induction m, hm using Nat.le_induction with
    | base => simp
    | succ m _ ih =>
      exact (dist_triangle _ (u m) _).trans (by linarith [hu m])
  have h' (k m) (hm : k ≤ m) := (h k m hm).trans (sub_le_self _ (hp m))
  have hc : CauchySeq u := by
    refine Metric.cauchySeq_iff'.mpr fun δ hδ ↦ ?_
    obtain ⟨k, hk⟩ := (he.eventually (gt_mem_nhds hδ)).exists
    exact ⟨k, fun m hm ↦ lt_of_le_of_lt (h' k m hm) hk⟩
  obtain ⟨y, hy⟩ := cauchySeq_tendsto_of_complete hc
  exact ⟨y, fun k ↦ le_of_tendsto (hy.dist tendsto_const_nhds)
    ((eventually_ge_atTop k).mono (h' k))⟩

/-- An approximation criterion for a decomposition with low-dimensional mixed product.
Each finite rational test must eventually be avoided on the pairs in U k with second
point outside U (k+1), with a margin for the remaining perturbations. -/
private theorem rectangle_bound {n : ℕ} (U : ℕ → Set X) (f : ℕ → ℕ → C(X × X, ℝ))
    {ε : ℕ → ℝ} (hp : ∀ k, 0 ≤ ε k) (he : Tendsto ε atTop (𝓝 0))
    (hu : ∀ k i, dist (f (k + 1) i) (f k i) ≤ ε k - ε (k + 1))
    (hsep : ∀ x y : X × X, x ≠ y → ∃ k i, 2 * ε k < dist (f k i x) (f k i y))
    (havoid : ∀ S : Fin (n + 1) → ℕ, Function.Injective S → ∀ q : Fin (n + 1) → ℚ,
      ∀ᶠ k in atTop, ∀ x ∈ U k, ∀ y ∉ U (k + 1),
        ∃ j, ε k < dist (f k (S j) (x, y)) (q j : ℝ)) :
    OpenProblems.CoveringDimLe n
      ({x | ∃ᶠ k in atTop, x ∈ U k} × {y | ∀ᶠ k in atTop, y ∉ U k} : Type) := by
  choose g hg using fun i ↦ close_limit (fun k ↦ f k i) hp he (fun k ↦ hu k i)
  have hdist (x : X × X) (i k) : dist (g i x) (f k i x) ≤ ε k :=
    (ContinuousMap.dist_apply_le_dist x).trans (hg i k)
  let G (x : X × X) (i) := g i x
  have hc : Continuous G := continuous_pi fun i ↦ (g i).continuous
  have hi : Function.Injective G := by
    intro x y h
    by_contra hn
    obtain ⟨k, i, hk⟩ := hsep x y hn
    have ha : g i x = g i y := congrFun h i
    have h' := hdist x i k
    rw [ha, dist_comm] at h'
    exact hk.not_ge ((dist_triangle _ (g i y) _).trans (by linarith [hdist y i k]))
  let A := {x | ∃ᶠ k in atTop, x ∈ U k}
  let B := {y | ∀ᶠ k in atTop, y ∉ U k}
  have hj := (hc.isClosedEmbedding hi).isEmbedding.comp
    ((IsEmbedding.subtypeVal (p := fun x ↦ x ∈ A)).prodMap
      (IsEmbedding.subtypeVal (p := fun y ↦ y ∈ B)))
  refine DimensionGap.coveringDimLe_of_largeInductiveDimLe
    (Decomposition.largeInductiveDimLe_of_embedding hj fun S q z hS ↦ ?_)
  have hx : ∃ᶠ k in atTop, z.1.val ∈ U k := z.1.property
  have hy : ∀ᶠ k in atTop, z.2.val ∉ U (k + 1) :=
    (tendsto_add_atTop_nat 1).eventually z.2.property
  obtain ⟨k, h₁, h₂, h₃⟩ := (hx.and_eventually (hy.and (havoid S hS q))).exists
  obtain ⟨j, hj⟩ := h₃ _ h₁ _ h₂
  refine ⟨j, fun heq ↦ hj.not_ge ?_⟩
  change g (S j) (z.1.val, z.2.val) = (q j : ℝ) at heq
  rw [← heq, dist_comm]
  exact hdist _ _ _

private theorem separating [Nonempty X] : ∃ f : ℕ → C(X × X, ℝ),
    ∀ x y, x ≠ y → ∃ δ : ℝ, 0 < δ ∧ ∀ n, ∃ u ≥ n, δ < dist (f u x) (f u y) := by
  let h (n : ℕ) : C(X × X, ℝ) :=
    ⟨fun z ↦ dist z (denseSeq (X × X) n), continuous_id.dist continuous_const⟩
  refine ⟨fun u ↦ h (Nat.unpair u).1, fun x y hxy ↦ ?_⟩
  have hd := dist_pos.mpr hxy
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := (denseRange_denseSeq (X × X)).exists_mem_open
    (Metric.isOpen_ball (x := x) (ε := dist x y / 4)) ⟨x, Metric.mem_ball_self (by positivity)⟩
    |>.elim fun a ha ↦ (⟨_, ⟨a, rfl⟩, ha⟩ : ∃ z ∈ range (denseSeq (X × X)),
      z ∈ Metric.ball x (dist x y / 4))
  refine ⟨dist x y / 4, by positivity, fun n ↦ ⟨Nat.pair a n, Nat.right_le_pair _ _, ?_⟩⟩
  simp only [Nat.unpair_pair, Real.dist_eq]
  change _ < |dist x _ - dist y _|
  rw [Metric.mem_ball, dist_comm] at ha
  have := dist_triangle_right x y (denseSeq (X × X) a)
  rw [abs_sub_comm]
  exact lt_of_lt_of_le (by linarith) (le_abs_self _)

/-- A system of charts gives a decomposition with a mixed product of dimension at most three. -/
private theorem System.mixed (s : System X) : ∃ A B : Set X, A ∪ B = univ ∧
    A.Nonempty ∧ B.Nonempty ∧ OpenProblems.CoveringDimLe 3 (A × B) := by
  classical
  have : Nonempty X := ⟨s.p⟩
  obtain ⟨f₀, hf₀⟩ := separating (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat ((Fin 4 → ℕ) × (Fin 4 → ℚ))
  let Q (k : ℕ) := ((Finset.range k).image e).filter fun c ↦
    Function.Injective c.1 ∧ ∀ r, c.1 r ∈ Finset.range k
  let St (k : ℕ) := {a : ℕ × (ℕ → C(X × X, ℝ)) × ℝ //
    0 < a.2.2 ∧ Inv s a.1 a.2.1 a.2.2 (Finset.range k)}
  have hs (k) (a : St k) : ∃ b : St (k + 1), b.val.2.2 ≤ a.val.2.2 / 2 ∧
      (∀ u ∉ Finset.range k, b.val.2.1 u = a.val.2.1 u) ∧
      (∀ u, dist (b.val.2.1 u) (a.val.2.1 u) ≤ a.val.2.2 / 2) ∧
      ∀ x y, 1 / 2 < s.L a.val.1 x → s.L b.val.1 y ≤ 1 / 2 → ∀ c ∈ Q k, ∃ r,
        b.val.2.2 < |b.val.2.1 (c.1 r) (x, y) - c.2 r| := by
    obtain ⟨j, _, f', ε', h₁, h₂, h₃, h₄, h₅, h₆⟩ := advance s a.val.1 a.val.2.1 a.property.1
      (Finset.range k) (Finset.range (k + 1)) a.property.2 (Q k)
      fun c hc ↦ (Finset.mem_filter.mp hc).2
    exact ⟨⟨(j, f', ε'), h₁, h₆⟩, h₂, h₃, h₄, h₅⟩
  choose next h₁ h₂ h₃ h₄ using hs
  let a₀ : St 0 := ⟨(0, f₀, 1), one_pos, fun _ _ _ _ u hu ↦ by simp at hu⟩
  let a : ∀ k, St k := fun k ↦ Nat.rec a₀ next k
  have ha (k) : a (k + 1) = next k (a k) := rfl
  let ε (k : ℕ) := (a (k + 1)).val.2.2
  have hpos (k) : 0 < (a k).val.2.2 := (a k).property.1
  have hle (k) : (a k).val.2.2 ≤ (1 / 2) ^ k := by
    induction k with
    | zero => exact le_rfl
    | succ k ih =>
      rw [ha, pow_succ]
      linarith [h₁ k (a k)]
  have ht : Tendsto ε atTop (𝓝 0) := by
    refine squeeze_zero (fun k ↦ (hpos (k + 1)).le) (fun k ↦ hle (k + 1)) ?_
    exact (tendsto_add_atTop_iff_nat 1).mpr
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))
  let U (k : ℕ) := {x | 1 / 2 < s.L (a k).val.1 x}
  have hstay (u k) (hk : k ≤ u + 1) : (a k).val.2.1 u = f₀ u := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [ha, h₂ k (a k) u (by simp; omega), ih (by omega)]
  have hb := rectangle_bound (n := 3) U (fun k ↦ (a (k + 1)).val.2.1) (ε := ε)
    (fun k ↦ (hpos (k + 1)).le) ht
    (fun k i ↦ by
      have h := h₃ (k + 1) (a (k + 1)) i
      have h' := h₁ (k + 1) (a (k + 1))
      rw [← ha] at h h'
      change _ ≤ (a (k + 1)).val.2.2 - (a (k + 1 + 1)).val.2.2
      exact h.trans (by linarith))
    (fun x y hxy ↦ by
      obtain ⟨δ, hδ, h⟩ := hf₀ x y hxy
      obtain ⟨n, hn⟩ := eventually_atTop.mp (ht.eventually (gt_mem_nhds (half_pos hδ)))
      obtain ⟨u, hu, hu'⟩ := h n
      refine ⟨u, u, ?_⟩
      rw [hstay u (u + 1) le_rfl]
      have := hn u hu
      linarith)
    (fun S hS q ↦ by
      obtain ⟨k₀, hk₀⟩ := he (S, q)
      filter_upwards [eventually_gt_atTop (k₀ + ∑ r, S r)] with k hk x hx y hy
      have hc : (S, q) ∈ Q k := by
        refine Finset.mem_filter.mpr ⟨Finset.mem_image.mpr
          ⟨k₀, Finset.mem_range.mpr (by omega), hk₀⟩, hS, fun r ↦ Finset.mem_range.mpr ?_⟩
        have := Finset.single_le_sum (f := S) (fun _ _ ↦ Nat.zero_le _) (Finset.mem_univ r)
        change S r < k
        omega
      exact h₄ k (a k) x y hx (not_lt.mp hy) (S, q) hc)
  have heq : {y | ∀ᶠ k in atTop, y ∉ U k} = {x | ∃ᶠ k in atTop, x ∈ U k}ᶜ := by
    ext y
    simp only [mem_ofPred_eq, mem_compl_iff, not_frequently]
  rw [heq] at hb
  refine ⟨_, _, union_compl_self _, ⟨s.p, ?_⟩, ⟨s.q, ?_⟩, hb⟩
  · exact (Eventually.of_forall fun k ↦ s.hp _).frequently
  rw [← heq]
  exact Eventually.of_forall fun k ↦ not_lt.mpr (s.hq _)

end Limit

/-! ## Charts on the tower -/

section Charts

open Node

/-- A vertex may be used together with a triangle. -/
def Reg {V : Type} (τ : Fin 3 → List V) : Node (List V) → Prop
  | old t => ∃ k, t = τ k
  | mid _ a b c _ _ | apex a b c | core a b c _ => a = τ 0 ∧ b = τ 1 ∧ c = τ 2

private theorem chart {X V ι D : Type} [TopologicalSpace X] [TopologicalSpace D] [Fintype ι]
    (w : ι → C(X, ℝ)) (nd : ι → Node (List V)) {b : Bool} {B : ℕ}
    (hB : ∀ k (v : Node (List V)), oa B k v ≠ 0 → side v = b)
    {Λ : Set (List V)} (hΛ : Λ.Finite) (pt : List V → X) (τ : X → Fin 3 → List V) {E : Set X}
    {valid : D → Prop} {out : D → Fin 3 → ℝ} (dat : X → D)
    (hτ : ∀ x k, (τ x k).length + k.val = B ∧ τ x k ∈ Λ)
    (hreg : ∀ x v, w v x ≠ 0 → side (nd v) = b → Reg (τ x) (nd v))
    (hc : ContinuousOn dat E) (hok : ∀ x ∈ E, valid (dat x))
    (hout : ∀ x ∈ E, ∀ k, out (dat x) k = av (fun v ↦ w v x) nd b (oa B k))
    (hW : ∀ x ∈ E, 0 < ∑ v, w v x * sw b (nd v)) :
    ∃ c : Chart X D valid out E, ∀ x k, c.pt (c.T x k) = pt (τ x k) := by
  classical
  let F (σ : Fin 3 → Λ) : Set X := {x | ∀ k, (σ k).val.length + k.val = B} ∩
    {x | ∀ v, side (nd v) = b → ¬ Reg (fun k ↦ (σ k).val) (nd v) → w v x = 0}
  refine ⟨{
    Λ := Λ
    fin := hΛ
    T := fun x k ↦ ⟨τ x k, (hτ x k).2⟩
    inj := ?_
    dat := dat
    cont := hc
    ok := hok
    pt := fun t ↦ pt t.val
    F := F
    closed := ?_
    mem := ?_
    glue := ?_ }, fun _ _ ↦ rfl⟩
  · intro x _ k l h
    have h' : τ x k = τ x l := congrArg Subtype.val h
    have h₁ := (hτ x k).1
    have h₂ := (hτ x l).1
    rw [h'] at h₁
    exact Fin.ext (by omega)
  · intro σ
    refine isClosed_const.inter ?_
    simp only [ofPred_forall]
    exact isClosed_iInter fun v ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
      isClosed_eq (w v).continuous continuous_const
  · exact fun x _ ↦ ⟨fun k ↦ (hτ x k).1, fun v h h' ↦ by_contra fun hn ↦ h' (hreg x v hn h)⟩
  · rintro σ x hx ⟨hl, hz⟩ k
    have hr (v) (hv : w v x ≠ 0) (hs : side (nd v) = b) : Reg (fun k ↦ (σ k).val) (nd v) :=
      by_contra fun h ↦ hv (hz v hs h)
    have trip {a b c : List V} (h : a = τ x 0 ∧ b = τ x 1 ∧ c = τ x 2)
        (h' : a = (σ 0).val ∧ b = (σ 1).val ∧ c = (σ 2).val) : τ x k = (σ k).val := by
      fin_cases k
      · exact h.1.symm.trans h'.1
      · exact h.2.1.symm.trans h'.2.1
      · exact h.2.2.symm.trans h'.2.2
    by_cases hold : ∃ v, w v x ≠ 0 ∧ side (nd v) = b ∧ ∀ t, nd v ≠ old t
    · left
      apply Subtype.ext
      obtain ⟨v, hv, hs, hn⟩ := hold
      have h₁ := hreg x v hv hs
      have h₂ := hr v hv hs
      cases hd : nd v with
      | old t => exact (hn t hd).elim
      | _ =>
        rw [hd] at h₁ h₂
        exact trip h₁ h₂
    push Not at hold
    rw [hout x hx k]
    simp only [hout x hx]
    by_cases hk : ∃ v, w v x ≠ 0 ∧ oa B k (nd v) ≠ 0
    · left
      apply Subtype.ext
      obtain ⟨v, hv, ho⟩ := hk
      have hs := hB k _ ho
      obtain ⟨t, ht⟩ := hold v hv hs
      have h₁ := hreg x v hv hs
      have h₂ := hr v hv hs
      rw [ht] at h₁ h₂ ho
      obtain ⟨r, hr⟩ := h₁
      obtain ⟨r', hr'⟩ := h₂
      change t = (σ r').val at hr'
      have hlen : t.length + k.val = B := by
        by_contra h
        exact ho (ite_eq_right h)
      have e₁ : r = k := Fin.ext (by have := (hτ x r).1; rw [← hr] at this; omega)
      have e₂ : r' = k := Fin.ext (by have := hl r'; rw [← hr'] at this; omega)
      subst e₁ e₂
      exact hr.symm.trans hr'
    · right
      push Not at hk
      refine ⟨?_, av_zero hk⟩
      have h := av_part (φ := oa B) (ψ := fun _ ↦ 0) (hW x hx) fun v hv ↦ by
        by_cases hs : side (nd v) = b
        · obtain ⟨t, ht⟩ := hold v hv hs
          have h₁ := hreg x v hv hs
          rw [show sw b (nd v) = 1 from ite_eq_left hs]
          rw [ht] at h₁ ⊢
          obtain ⟨r, rfl⟩ := h₁
          simp [oa_old (hτ x r).1]
        · have h0 (k) : oa B k (nd v) = 0 := by_contra fun h ↦ hs (hB k _ h)
          simp [h0, sw, hs]
      rwa [av_zero (φ := fun _ ↦ 0) (fun _ _ ↦ rfl), add_zero] at h

/-- Two points whose faces at a level meet a common simplex. -/
def Near (i : ℕ) (x z : tower.Space) : Prop := ∃ s ∈ (lev i).S,
  (∃ y : tower.Thread, Quotient.mk tower.glue y = x ∧ ∃ v ∈ s, v ∈ (y.val i).val) ∧
    ∃ y : tower.Thread, Quotient.mk tower.glue y = z ∧ ∃ v ∈ s, v ∈ (y.val i).val

/-- Degree of the cylinders at a level. -/
def md (i : ℕ) : ℕ := (lev i).n * (lev i).n

private theorem md_dvd {i j : ℕ} (h : i < j) : md i ∣ (lev j).n := by
  induction j, h using Nat.le_induction with
  | base => exact dvd_refl (md i)
  | succ j _ ih => exact ih.trans (dvd_mul_right _ _)

private theorem partition (i : ℕ) : ∃ (ι : Type) (_ : Fintype ι) (nd : ι → (lev (i + 1)).V)
    (w : ι → C(tower.Space, ℝ)), (∀ v x, 0 ≤ w v x) ∧ (∀ x, ∑ v, w v x = 1) ∧
      ∀ v x, w v x ≠ 0 → x ∈ tower.star (i + 1) (nd v) := by
  let A : Set (lev (i + 1)).V := {v | ∃ s ∈ (lev (i + 1)).S, v ∈ s}
  have hA : A.Finite := by
    refine ((lev (i + 1)).fin.biUnion fun s _ ↦ List.finite_toSet s).subset ?_
    rintro v ⟨s, hs, hv⟩
    exact mem_iUnion₂.mpr ⟨s, hs, hv⟩
  have : Finite A := hA
  let := Fintype.ofFinite A
  obtain ⟨f, hf⟩ := PartitionOfUnity.exists_isSubordinate (X := tower.Space) isClosed_univ
    (fun v : A ↦ tower.star (i + 1) v.val) (fun v ↦ tower.star_open (i + 1) v.val)
    (fun x _ ↦ by
      obtain ⟨v, hv⟩ := tower.star_cover (i + 1) x
      obtain ⟨y, hy⟩ := Quotient.exists_rep x
      obtain ⟨s, hs, h⟩ := (y.val (i + 1)).property.2
      exact mem_iUnion.mpr ⟨⟨v, s, hs, h v (hv y hy)⟩, hv⟩)
  refine ⟨A, inferInstance, Subtype.val, fun v ↦ f v, fun v x ↦ f.nonneg v x, fun x ↦ ?_,
    fun v x hv ↦ hf v (subset_tsupport _ hv)⟩
  rw [← finsum_eq_sum_of_fintype]
  exact f.sum_eq_one (mem_univ x)

private theorem av_cont {X V ι : Type} [TopologicalSpace X] [Fintype ι] (w : ι → C(X, ℝ))
    (nd : ι → Node (List V)) (b : Bool) (φ : Node (List V) → ℝ) {E : Set X}
    (hW : ∀ x ∈ E, 0 < ∑ v, w v x * sw b (nd v)) :
    ContinuousOn (fun x ↦ av (fun v ↦ w v x) nd b φ) E := by
  unfold av
  exact ContinuousOn.div (by fun_prop) (by fun_prop) fun x hx ↦ (hW x hx).ne'

private theorem avr_cont {X V ι : Type} [TopologicalSpace X] [Fintype ι] (w : ι → C(X, ℝ))
    (nd : ι → Node (List V)) (b : Bool) (m : ℕ) {E : Set X}
    (hW : ∀ x ∈ E, 0 < ∑ v, w v x * sw b (nd v)) :
    ContinuousOn (fun x ↦ avr (fun v ↦ w v x) nd b m) E := by
  unfold avr
  exact ContinuousOn.div (by fun_prop) (by fun_prop) fun x hx ↦ by
    exact_mod_cast (hW x hx).ne'

private theorem level (i : ℕ) : ∃ L : C(tower.Space, ℝ),
    (∃ c : Chart tower.Space XD (ValidX (md i)) Prod.fst {x | 1 / 3 ≤ L x},
      ∀ x k, Near i x (c.pt (c.T x k))) ∧
    (∀ j < i, ∃ c : Chart tower.Space YD (ValidY (md j)) Prod.fst {x | 1 / 3 ≤ 1 - L x},
      ∀ x k, Near i x (c.pt (c.T x k))) ∧
    (∀ x, (∀ v : (lev i).next.V, x ∈ tower.star (i + 1) v → side v = false) → L x = 1) ∧
    ∀ x, (∀ v : (lev i).next.V, x ∈ tower.star (i + 1) v → side v = true) → L x = 0 := by
  classical
  obtain ⟨ι, _, nd', w, hw, hsum, hstar⟩ := partition i
  let nd : ι → Node (List (lev i).V) := nd'
  have hx (x : tower.Space) :
      ∃ (τ τ' : Fin 3 → List (lev i).V) (a a' : ℕ) (t : List (lev i).V), t ∈ (lev i).S ∧
        (∀ k, (τ k).length + k.val = 3 ∧ τ k ⊆ t) ∧ (∀ k, (τ' k).length + k.val = 6 ∧ τ' k ⊆ t) ∧
        a < 3 * ((lev i).n * (lev i).n) ∧
        ((∀ v, w v x ≠ 0 → side (nd v) = false → low₁ τ ((lev i).n * (lev i).n) a (nd v)) ∨
          ∀ v, w v x ≠ 0 → side (nd v) = false → low₂ τ ((lev i).n * (lev i).n) a (nd v)) ∧
        ((∀ v, w v x ≠ 0 → side (nd v) = true → high₁ τ' (lev i).n a' (nd v)) ∨
          ∀ v, w v x ≠ 0 → side (nd v) = true → high₂ τ' (lev i).n a' (nd v)) ∧
        ∃ y : tower.Thread, Quotient.mk tower.glue y = x ∧ ∃ u ∈ t, u ∈ (y.val i).val := by
    obtain ⟨y, hy⟩ := Quotient.exists_rep x
    obtain ⟨s, hs, hf⟩ := (y.val (i + 1)).property.2
    obtain ⟨τ, τ', a, a', t, ht, h₁, h₂, ha, h₃, h₄, h₅⟩ := (lev i).cells s hs
    have hv (v : ι) (h : w v x ≠ 0) : nd v ∈ s := hf _ (hstar v x h y hy)
    have hu : ∃ u ∈ t, u ∈ (y.val i).val := by
      obtain ⟨v, hv⟩ := (y.val (i + 1)).property.1
      obtain ⟨u, hu⟩ := (lev i).toNext.ne s hs v (hf v hv)
      refine ⟨u, h₅ v (hf v hv) u hu, ?_⟩
      rw [← y.property i]
      exact (tower.P i).mem_down.mpr ⟨v, hv, hu⟩
    exact ⟨τ, τ', a, a', t, ht, h₁, h₂, ha,
      h₃.imp (fun h v hv' ↦ h _ (hv v hv')) fun h v hv' ↦ h _ (hv v hv'),
      h₄.imp (fun h v hv' ↦ h _ (hv v hv')) fun h v hv' ↦ h _ (hv v hv'), y, hy, hu⟩
  choose τ τ' a a' t ht h₁ h₂ ha h₃ h₄ h₅ using hx
  let Λ : Set (List (lev i).V) := {l | l ≠ [] ∧ l.length ≤ 6 ∧ ∃ s ∈ (lev i).S, l ⊆ s}
  have hΛ : Λ.Finite := by
    refine ((lev i).fin.biUnion fun s _ ↦ lists_fin _ (List.finite_toSet s) 6).subset ?_
    rintro l ⟨_, hl, s, hs, h⟩
    exact mem_iUnion₂.mpr ⟨s, hs, hl, fun _ hx ↦ h hx⟩
  have hpt (l : List (lev i).V) : ∃ z : tower.Space, l ∈ Λ → ∃ y : tower.Thread,
      Quotient.mk tower.glue y = z ∧ ∃ v ∈ l, v ∈ (y.val i).val := by
    by_cases hl : l ∈ Λ
    swap
    · have : Nonempty tower.Space := by
        obtain ⟨s, hs, h⟩ := (lev i).w.rainbow _ (lev i).w.mem
        obtain ⟨u, hu, -⟩ := h 0
        obtain ⟨y, -⟩ := tower.through i s hs u hu
        exact ⟨Quotient.mk _ y⟩
      exact ⟨Classical.arbitrary _, fun h ↦ (hl h).elim⟩
    obtain ⟨hne, _, s, hs, hls⟩ := hl
    obtain ⟨v, hv⟩ := List.exists_mem_of_ne_nil l hne
    obtain ⟨y, hy⟩ := tower.through i s hs v (hls hv)
    exact ⟨Quotient.mk _ y, fun _ ↦ ⟨y, rfl, v, hv, by rw [hy]; rfl⟩⟩
  choose pt hpt using hpt
  have near {x : tower.Space} {l} (hl : l ∈ Λ) (hlt : l ⊆ t x) : Near i x (pt l) := by
    obtain ⟨y, hy, v, hv, hv'⟩ := hpt l hl
    exact ⟨t x, ht x, h₅ x, y, hy, v, hlt hv, hv'⟩
  have m₁ (x k) : (τ x k).length + k.val = 3 ∧ τ x k ∈ Λ := by
    have h := h₁ x k
    refine ⟨h.1, fun h0 ↦ ?_, by omega, t x, ht x, h.2⟩
    rw [h0, List.length_nil] at h
    omega
  have m₂ (x k) : (τ' x k).length + k.val = 6 ∧ τ' x k ∈ Λ := by
    have h := h₂ x k
    refine ⟨h.1, fun h0 ↦ ?_, by omega, t x, ht x, h.2⟩
    rw [h0, List.length_nil] at h
    omega
  let L : C(tower.Space, ℝ) := ⟨fun x ↦ ∑ v, w v x * sw false (nd v), by fun_prop⟩
  have hL (x) : L x = ∑ v, w v x * sw false (nd v) := rfl
  have hL' (x) : 1 - L x = ∑ v, w v x * sw true (nd v) := by
    rw [hL, ← hsum x, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun v _ ↦ ?_
    cases h : side (nd v) <;> simp [sw, h]
  have n4 : 4 ≤ (lev i).n * (lev i).n := by nlinarith [(lev i).two]
  have W₁ (x) (hx : x ∈ {x | 1 / 3 ≤ L x}) : 0 < ∑ v, w v x * sw false (nd v) := by
    rw [← hL]
    exact lt_of_lt_of_le (by norm_num) hx
  have W₂ (x) (hx : x ∈ {x | 1 / 3 ≤ 1 - L x}) : 0 < ∑ v, w v x * sw true (nd v) := by
    rw [← hL']
    exact lt_of_lt_of_le (by norm_num) hx
  refine ⟨L, ?_, fun j hj ↦ ?_, fun x h ↦ ?_, fun x h ↦ ?_⟩
  · obtain ⟨c, hc⟩ := chart (E := {x | 1 / 3 ≤ L x}) (valid := ValidX (md i))
      (out := Prod.fst) w nd (fun _ _ ↦ oa_side) hΛ pt τ
      (fun x ↦ datX (fun v ↦ w v x) nd (md i)) m₁ (fun x v hv hs ↦ by
        rcases h₃ x with h | h <;> rcases h v hv hs with h | h | h | h <;> rw [h]
        all_goals first
          | exact ⟨rfl, rfl, rfl⟩
          | exact ⟨_, rfl⟩)
      ((continuousOn_pi.mpr fun k ↦ av_cont w nd false _ W₁).prodMk
        ((avr_cont w nd false _ W₁).prodMk (continuousOn_pi.mpr fun k ↦ av_cont w nd false _ W₁)))
      (fun x hx ↦ low_valid (hw · x) (W₁ x hx) (fun k ↦ (h₁ x k).1) n4 (ha x) (h₃ x))
      (fun _ _ _ ↦ rfl) W₁
    exact ⟨c, fun x k ↦ hc x k ▸ near (m₁ x k).2 (h₁ x k).2⟩
  · have hm : md j ≠ 0 := by
      have := (lev j).two
      unfold md
      positivity
    obtain ⟨c, hc⟩ := chart (E := {x | 1 / 3 ≤ 1 - L x}) (valid := ValidY (md j))
      (out := Prod.fst) w nd (fun _ _ ↦ oa_side') hΛ pt τ'
      (fun x ↦ datY (fun v ↦ w v x) nd (md j)) m₂ (fun x v hv hs ↦ by
        rcases h₄ x with h | h
        · rcases h v hv hs with h | h | h | h <;> rw [h]
          all_goals first
            | exact ⟨rfl, rfl, rfl⟩
            | exact ⟨_, rfl⟩
        · rcases h v hv hs with h | h | h <;> rw [h] <;> exact ⟨rfl, rfl, rfl⟩)
      ((continuousOn_pi.mpr fun k ↦ av_cont w nd true _ W₂).prodMk (avr_cont w nd true _ W₂))
      (fun x hx ↦ high_valid (hw · x) (W₂ x hx) (fun k ↦ (h₂ x k).1) hm (md_dvd hj) (h₄ x))
      (fun _ _ _ ↦ rfl) W₂
    exact ⟨c, fun x k ↦ hc x k ▸ near (m₂ x k).2 (h₂ x k).2⟩
  · rw [hL, ← hsum x]
    refine Finset.sum_congr rfl fun v _ ↦ ?_
    by_cases hv : w v x = 0
    · rw [hv, zero_mul]
    rw [show sw false (nd v) = 1 from ite_eq_left (h _ (hstar v x hv)), mul_one]
  · rw [hL]
    refine Finset.sum_eq_zero fun v _ ↦ ?_
    by_cases hv : w v x = 0
    · rw [hv, zero_mul]
    rw [show sw false (nd v) = 0 from ite_eq_right (by
      rw [show side (nd v) = true from h _ (hstar v x hv)]; decide), mul_zero]

/-! ### Two points staying on one side -/

attribute [local instance] Level.pos

private theorem up_both (D : Level) {t : List D.V} (ht : t ∈ D.S) {x : D.V} (hx : x ∈ t) :
    ∃ s ∈ D.next.S, old [x] ∈ s ∧ old [x, x, x, x, x] ∈ s := by
  refine ⟨[mid true t [x, x, x, x, x] [x, x, x, x] 0 0, old t, old [x, x, x, x, x],
    mid false [x, x, x] [x, x] [x] (D.n * D.n / 2) 1, old [x], old [x]],
    ⟨t, _, _, _, _, _, ⟨t, ht, flag_point hx⟩, _, _, _, _, _, _, rfl,
      ⟨(0 : Fin D.n), Or.inl (Or.inl (Or.inl (Or.inl ⟨rfl, rfl, rfl⟩)))⟩,
      cylinder_mid (by nlinarith [D.two]) _ _ _⟩, by simp, by simp⟩

private theorem mem_five {α : Type*} (u v : α) : u ∈ [v, v, v, v, v] ↔ u = v := by
  simp

private theorem anchor (b : Bool) : ∃ x : tower.Space, ∀ i, ∀ v : (lev i).next.V,
    x ∈ tower.star (i + 1) v → side v = b := by
  let l {D : Level} (x : D.V) : List D.V := if b then [x, x, x, x, x] else [x]
  let A (k : ℕ) := {v : (lev k).V // ∃ s ∈ (lev k).S, v ∈ s}
  have hn (k) (v : A k) : ∃ s ∈ (lev k).next.S, (old (l v.val) : (lev k).next.V) ∈ s := by
    obtain ⟨t, ht, hv⟩ := v.property
    obtain ⟨s, hs, h₁, h₂⟩ := up_both (lev k) ht hv
    refine ⟨s, hs, ?_⟩
    cases b
    · exact h₁
    · exact h₂
  let next (k) (v : A k) : A (k + 1) := ⟨old (l v.val), hn k v⟩
  let a₀ : A 0 := (⟨0, [5, 4, 3, 2, 1, 0], rfl, by decide⟩ :
    {v : Fin 6 // ∃ s ∈ ({[5, 4, 3, 2, 1, 0]} : Set (List (Fin 6))), v ∈ s})
  let a : ∀ k, A k := fun k ↦ Nat.rec a₀ next k
  let y : tower.Seq := fun k ↦ ⟨{(a k).val}, singleton_nonempty _, (a k).property.elim
    fun s h ↦ ⟨s, h.1, fun u (hu : u = (a k).val) ↦ hu ▸ h.2⟩⟩
  have hy : y ∈ tower.threads := by
    intro k
    apply Subtype.ext
    ext u
    rw [Link.mem_down]
    have hl : u ∈ l (a k).val ↔ u = (a k).val := by
      cases b
      · exact List.mem_singleton
      · exact mem_five u _
    constructor
    · rintro ⟨v, hv, hu⟩
      obtain rfl : v = (a (k + 1)).val := hv
      exact hl.mp hu
    · intro hu
      exact ⟨(a (k + 1)).val, rfl, hl.mpr hu⟩
  refine ⟨Quotient.mk _ ⟨y, hy⟩, fun i v hv ↦ ?_⟩
  have h : v = (a (i + 1)).val := hv ⟨y, hy⟩ rfl
  rw [h]
  change side (old (l (a i).val)) = b
  cases b <;> simp [l, side]

end Charts

/-- The union-product inequality fails for a compact metrizable space of dimension five:
it is the union of two sets with a product of dimension at most three. -/
public theorem disproved :
    ¬ RecentProgress2.DranishnikovCompactUnionDimLeProductPlusOne := by
  intro hall
  let := metrizableSpaceMetric tower.Space
  have small (ρ : ℝ) (hρ : 0 < ρ) : ∀ᶠ k in atTop, ∀ x z, Near k x z → dist x z < ρ := by
    obtain ⟨n, hn⟩ := tower.mesh {p | dist p.1 p.2 < ρ}
      (isOpen_lt (continuous_fst.dist continuous_snd) continuous_const) (fun x ↦ by simpa)
    filter_upwards [eventually_ge_atTop n] with k hk
    rintro _ _ ⟨s, hs, ⟨y, rfl, hy⟩, y', rfl, hy'⟩
    exact hn k hk s hs y y' hy hy'
  choose L hlow hhigh h₁ h₀ using level
  choose low hl using hlow
  choose high hh using hhigh
  obtain ⟨p, hp⟩ := anchor false
  obtain ⟨q, hq⟩ := anchor true
  let s : System tower.Space := {
    L := L
    m := md
    ne := fun i ↦ by
      have := (lev i).two
      unfold md
      positivity
    low := low
    high := fun i j h ↦ high j i h
    finel := fun ρ hρ ↦ (small ρ hρ).mono fun i h x _ r ↦ h _ _ (hl i x r)
    fineh := fun ρ hρ ↦ (small ρ hρ).mono fun j h i hij x _ r ↦ h _ _ (hh j i hij x r)
    p := p
    q := q
    hp := fun i ↦ by rw [h₁ i p (hp i)]; norm_num
    hq := fun i ↦ by rw [h₀ i q (hq i)]; norm_num }
  obtain ⟨A, B, hu, ha, hb, hd⟩ := s.mixed
  exact tower.lower (hall tower.Space A B 3 inferInstance inferInstance hu ha hb hd)


end TopologyByExample.OpenProblems.Resolved.TbeOp1670

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.SparseTwin085
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# Keller's theorem and the symmetry profile of the Hilbert cube

This file establishes the complete symmetry profile of the Hilbert cube `ℕ → unitInterval`:

* `TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous`: the Hilbert cube is bihomogeneous.
* `TopologyByExample.PolishSpaces.hilbertCube_homogeneous`: the Hilbert cube is homogeneous
  (Keller's theorem).
* `TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous`: the Hilbert cube is
  countable dense homogeneous.

The proof follows the elementary boundary-pushing isotopy method (Keller 1931 / Fort 1962 /
van Mill §6.1):

1. On `[-1, 1]²`, an explicit piecewise-linear radial isotopy fixes the left edge `{-1} × [-1, 1]`
   pointwise and pushes the right edge `{1} × [-1, 1]` strictly into the open interior
   `(-1, 1) × [-1, 1]`. Rescaling to `[0, 2ε] × [0, 1]` and `[1 - 2ε, 1] × [0, 1]` yields a
   boundary-pushing isotopy on `unitInterval × unitInterval` fixing `[2ε, 1 - 2ε] × [0, 1]`
   pointwise and moving the first coordinate by at most `2ε`.
2. Applying this isotopy inductively to coordinate pairs `(n, m_n)` with `m_n > n` chosen large
   enough and `ε_n > 0` small enough for both the forward and inverse compositions to converge
   uniformly on `unitInterval × (ℕ → unitInterval)` yields an ambient isotopy pushing any pair
   of points `p, q ∈ ℕ → unitInterval` simultaneously into the pseudo-interior `(0, 1)^ℕ`.
3. In the pseudo-interior `(0, 1)^ℕ`, coordinatewise three-piece linear involutions swap any two
   points, giving bihomogeneity and hence homogeneity.
4. Combining homogeneity with finite-cylinder Banach bumps on the head coordinates and the
   pseudo-interior isotopy modulated by a continuous bump function on the tail yields local bump
   homeomorphisms, and `cdh_of_local_bump_homeomorphs` delivers countable dense homogeneity.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval
open scoped NNReal

namespace TopologyByExample.PolishSpaces

/-! ### Part 1: Explicit 2D piecewise-linear boundary-pushing isotopy -/

section PushSquare

/-- Two-piece linear homeomorphism of `[-3, 3]` fixing `-3` and `3` and sending `a` to `b`
(for `a, b ∈ (-3, 3)`). -/
private def pl3 (a b s : ℝ) : ℝ :=
  if s ≤ a then -3 + (s + 3) * (b + 3) / (a + 3)
  else b + (s - a) * (3 - b) / (3 - a)

private lemma pl3_eq_at_a {a b : ℝ} (ha : -3 < a) :
    -3 + (a + 3) * (b + 3) / (a + 3) = b + (a - a) * (3 - b) / (3 - a) := by
  have hne : a + 3 ≠ 0 := by linarith
  field_simp [hne]
  ring

private lemma pl3_self {a : ℝ} (ha1 : -3 < a) (ha2 : a < 3) (s : ℝ) : pl3 a a s = s := by
  unfold pl3
  split_ifs with h
  · have hne : a + 3 ≠ 0 := by linarith
    field_simp [hne]; ring
  · have hne : 3 - a ≠ 0 := by linarith
    field_simp [hne]; ring

private lemma pl3_neg_three {a b : ℝ} (ha : -3 < a) : pl3 a b (-3) = -3 := by
  simp only [pl3, ha.le, ↓reduceIte, neg_add_cancel, zero_mul, zero_div, add_zero]

private lemma pl3_three {a b : ℝ} (ha : a < 3) : pl3 a b 3 = 3 := by
  have hnot : ¬(3 ≤ a) := not_le.2 ha
  have hne : 3 - a ≠ 0 := by linarith
  simp only [pl3, hnot, ↓reduceIte]
  field_simp [hne]; ring

private lemma pl3_inv {a b : ℝ} (ha1 : -3 < a) (ha2 : a < 3) (hb1 : -3 < b) (hb2 : b < 3)
    (s : ℝ) : pl3 b a (pl3 a b s) = s := by
  have ha1' : a + 3 ≠ 0 := by linarith
  have ha2' : 3 - a ≠ 0 := by linarith
  have hb1' : b + 3 ≠ 0 := by linarith
  have hb2' : 3 - b ≠ 0 := by linarith
  have ha1pos : 0 < a + 3 := by linarith
  have ha2pos : 0 < 3 - a := by linarith
  have hb1pos : 0 < b + 3 := by linarith
  have hb2pos : 0 < 3 - b := by linarith
  unfold pl3
  split_ifs with h1 h2 h3
  · field_simp [ha1', hb1']; ring
  · exfalso
    apply h2
    have hdiv : (s + 3) * (b + 3) / (a + 3) ≤ b + 3 := by
      rw [div_le_iff₀ ha1pos]; nlinarith
    linarith
  · exfalso
    have hpos : 0 < (s - a) * (3 - b) / (3 - a) :=
      div_pos (mul_pos (by linarith) hb2pos) ha2pos
    linarith
  · field_simp [ha2', hb2']; ring

private lemma pl3_mem_Icc {a b : ℝ} (ha1 : -3 < a) (ha2 : a < 3) (hb1 : -3 < b) (hb2 : b < 3)
    {s : ℝ} (hs1 : -3 ≤ s) (hs2 : s ≤ 3) : -3 ≤ pl3 a b s ∧ pl3 a b s ≤ 3 := by
  have ha1pos : 0 < a + 3 := by linarith
  have ha2pos : 0 < 3 - a := by linarith
  have hb1pos : 0 < b + 3 := by linarith
  have hb2pos : 0 < 3 - b := by linarith
  unfold pl3
  split_ifs with h
  · constructor
    · have : 0 ≤ (s + 3) * (b + 3) / (a + 3) :=
        div_nonneg (mul_nonneg (by linarith) hb1pos.le) ha1pos.le
      linarith
    · have hdiv : (s + 3) * (b + 3) / (a + 3) ≤ b + 3 := by
        rw [div_le_iff₀ ha1pos]; nlinarith
      linarith
  · constructor
    · have : 0 ≤ (s - a) * (3 - b) / (3 - a) :=
        div_nonneg (mul_nonneg (by linarith) hb2pos.le) ha2pos.le
      linarith
    · have hdiv : (s - a) * (3 - b) / (3 - a) ≤ 3 - b := by
        rw [div_le_iff₀ ha2pos]; nlinarith
      linarith

private lemma pl3_mem_Ioo {a b : ℝ} (ha1 : -3 < a) (ha2 : a < 3) (hb1 : -3 < b) (hb2 : b < 3)
    {s : ℝ} (hs1 : -3 < s) (hs2 : s < 3) : -3 < pl3 a b s ∧ pl3 a b s < 3 := by
  have ha1pos : 0 < a + 3 := by linarith
  have ha2pos : 0 < 3 - a := by linarith
  have hb1pos : 0 < b + 3 := by linarith
  have hb2pos : 0 < 3 - b := by linarith
  unfold pl3
  split_ifs with h
  · constructor
    · have : 0 < (s + 3) * (b + 3) / (a + 3) := div_pos (mul_pos (by linarith) hb1pos) ha1pos
      linarith
    · have hdiv : (s + 3) * (b + 3) / (a + 3) ≤ b + 3 := by
        rw [div_le_iff₀ ha1pos]; nlinarith
      linarith
  · constructor
    · have : 0 < (s - a) * (3 - b) / (3 - a) := div_pos (mul_pos (by linarith) hb2pos) ha2pos
      linarith
    · have hdiv : (s - a) * (3 - b) / (3 - a) < 3 - b := by
        rw [div_lt_iff₀ ha2pos]; nlinarith
      linarith

private lemma continuous_pl3_param {α : Type*} [TopologicalSpace α]
    {a b s : α → ℝ} (ha : Continuous a) (hb : Continuous b) (hs : Continuous s)
    (ha1 : ∀ x, -3 < a x) (ha2 : ∀ x, a x < 3) :
    Continuous (fun x ↦ pl3 (a x) (b x) (s x)) := by
  have hf : Continuous (fun x ↦ -3 + (s x + 3) * (b x + 3) / (a x + 3)) :=
    continuous_const.add (((hs.add continuous_const).mul (hb.add continuous_const)).div
      (ha.add continuous_const) fun x ↦ by linarith [ha1 x])
  have hg : Continuous (fun x ↦ b x + (s x - a x) * (3 - b x) / (3 - a x)) :=
    hb.add (((hs.sub ha).mul (continuous_const.sub hb)).div
      (continuous_const.sub ha) fun x ↦ by linarith [ha2 x])
  exact Continuous.if_le hf hg hs ha fun x hx ↦ by
    rw [hx]; exact pl3_eq_at_a (ha1 x)

/-- Parametrization of the bottom, right, and top edges of `[-1, 1]²` by `s ∈ [-3, 3]`:
bottom `[-3, -1]`, right `[-1, 1]`, top `[1, 3]`. -/
private def edgePt (s : ℝ) : ℝ × ℝ :=
  (min 1 (2 - |s|), max (-1) (min 1 s))

private lemma continuous_edgePt : Continuous edgePt :=
  (continuous_const.min (continuous_const.sub continuous_abs)).prodMk
    (continuous_const.max (continuous_const.min continuous_id))

private lemma edgePt_norm_eq_one {s : ℝ} (hs1 : -3 ≤ s) (hs2 : s ≤ 3) :
    max |(edgePt s).1| |(edgePt s).2| = 1 := by
  dsimp only [edgePt]
  by_cases h1 : s ≤ -1
  · have habs : |s| = -s := abs_of_nonpos (by linarith)
    have hmin1 : min (1 : ℝ) (2 - |s|) = 2 + s := by
      rw [habs, sub_neg_eq_add]; exact min_eq_right (by linarith)
    have hmax2 : max (-1 : ℝ) (min 1 s) = -1 := by
      rw [min_eq_right (by linarith)]; exact max_eq_left h1
    rw [hmin1, hmax2, abs_neg, abs_one]
    exact max_eq_right (abs_le.2 ⟨by linarith, by linarith⟩)
  · by_cases h2 : s ≤ 1
    · have habs : |s| ≤ 1 := abs_le.2 ⟨by linarith, h2⟩
      have hmin1 : min (1 : ℝ) (2 - |s|) = 1 := min_eq_left (by linarith)
      have hmax2 : max (-1 : ℝ) (min 1 s) = s := by
        rw [min_eq_right h2]; exact max_eq_right (by linarith)
      rw [hmin1, hmax2, abs_one]
      exact max_eq_left habs
    · have habs : |s| = s := abs_of_nonneg (by linarith)
      have hmin1 : min (1 : ℝ) (2 - |s|) = 2 - s := by rw [habs]; exact min_eq_right (by linarith)
      have hmax2 : max (-1 : ℝ) (min 1 s) = 1 := by
        rw [min_eq_left (by linarith)]; exact max_eq_right (by norm_num)
      rw [hmin1, hmax2, abs_one]
      exact max_eq_right (abs_le.2 ⟨by linarith, by linarith⟩)

private lemma edgePt_fst_gt_neg_one {s : ℝ} (hs1 : -3 < s) (hs2 : s < 3) :
    -1 < (edgePt s).1 := by
  dsimp only [edgePt]
  rw [lt_min_iff]
  have habs : |s| < 3 := abs_lt.2 ⟨hs1, hs2⟩
  exact ⟨by norm_num, by linarith⟩

private lemma toParam_edgePt {s : ℝ} :
    (2 - (edgePt s).1) * (edgePt s).2 = s := by
  dsimp only [edgePt]
  by_cases h1 : s ≤ -1
  · have habs : |s| = -s := abs_of_nonpos (by linarith)
    rw [habs, min_eq_right (by linarith), min_eq_right (by linarith), max_eq_left (by linarith)]
    ring
  · by_cases h2 : s ≤ 1
    · have habs : |s| ≤ 1 := abs_le.2 ⟨by linarith, h2⟩
      rw [min_eq_left (by linarith), min_eq_right h2, max_eq_right (by linarith)]
      ring
    · have habs : |s| = s := abs_of_nonneg (by linarith)
      rw [habs, min_eq_right (by linarith), min_eq_left (by linarith), max_eq_right (by norm_num)]
      ring

private lemma edgePt_toParam {u v : ℝ} (hnorm : max |u| |v| = 1) (hu : -|v| ≤ u) :
    edgePt ((2 - u) * v) = (u, v) := by
  have hu_le : |u| ≤ 1 := (le_max_left _ _).trans_eq hnorm
  have hv_le : |v| ≤ 1 := (le_max_right _ _).trans_eq hnorm
  have hu1 : -1 ≤ u ∧ u ≤ 1 := abs_le.1 hu_le
  have hv1 : -1 ≤ v ∧ v ≤ 1 := abs_le.1 hv_le
  rcases max_choice |u| |v| with hmax | hmax
  · have habs_u : |u| = 1 := hmax.symm.trans hnorm
    rcases eq_or_eq_neg_of_abs_eq habs_u with rfl | rfl
    · dsimp only [edgePt]
      have hs : (2 - (1 : ℝ)) * v = v := by ring
      rw [hs, min_eq_left (by linarith), min_eq_right hv1.2, max_eq_right hv1.1]
    · have habs_v : |v| = 1 := le_antisymm hv_le (by linarith)
      rcases eq_or_eq_neg_of_abs_eq habs_v with rfl | rfl <;>
        · dsimp only [edgePt]; norm_num
  · have habs_v : |v| = 1 := hmax.symm.trans hnorm
    rcases eq_or_eq_neg_of_abs_eq habs_v with rfl | rfl
    · dsimp only [edgePt]
      have hs : (2 - u) * 1 = 2 - u := by ring
      have habs : |2 - u| = 2 - u := abs_of_nonneg (by linarith)
      rw [hs, habs, min_eq_right (by linarith), min_eq_left (by linarith),
        max_eq_right (by norm_num)]
      ext <;> ring
    · dsimp only [edgePt]
      have hs : (2 - u) * (-1) = u - 2 := by ring
      have habs : |u - 2| = 2 - u := by
        rw [abs_of_nonpos (by linarith)]; ring
      rw [hs, habs, min_eq_right (by linarith), min_eq_right (by linarith),
        max_eq_left (by linarith)]
      ext <;> ring

private lemma toParam_mem_Icc {u v : ℝ} (hu : |u| ≤ 1) (hv : |v| ≤ 1) :
    -3 ≤ (2 - u) * v ∧ (2 - u) * v ≤ 3 := by
  have hu1 : -1 ≤ u ∧ u ≤ 1 := abs_le.1 hu
  have h2u : 0 ≤ 2 - u := by linarith
  have habs : |(2 - u) * v| ≤ 3 := by
    rw [abs_mul, abs_of_nonneg h2u]
    nlinarith [abs_nonneg v]
  exact abs_le.1 habs

private lemma toParam_mem_Ioo {u v : ℝ} (hnorm : max |u| |v| = 1) (hu : -|v| < u) :
    -3 < (2 - u) * v ∧ (2 - u) * v < 3 := by
  have hu_le : |u| ≤ 1 := (le_max_left _ _).trans_eq hnorm
  have hv_le : |v| ≤ 1 := (le_max_right _ _).trans_eq hnorm
  have hu1 : -1 < u := by linarith [hv_le]
  have h2u_pos : 0 < 2 - u := by linarith [(abs_le.1 hu_le).2]
  have h2u_lt : 2 - u < 3 := by linarith
  have habs : |(2 - u) * v| < 3 := by
    rw [abs_mul, abs_of_pos h2u_pos]
    calc (2 - u) * |v| ≤ (2 - u) * 1 := mul_le_mul_of_nonneg_left hv_le h2u_pos.le
      _ < 3 := by linarith
  exact abs_lt.1 habs

/-- Auxiliary radial formula for `rotSq`, globally continuous on `(-3, 3) × (-3, 3) × ℝ²`. -/
private def rotSqAux (a b : ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  let r := max |p.1| |p.2|
  if r = 0 then (0, 0)
  else
    let s := pl3 a b ((2 - p.1 / r) * (p.2 / r))
    let e := edgePt s
    (r * e.1, r * e.2)

private lemma rotSqAux_norm {a b : ℝ} (ha1 : -3 < a) (ha2 : a < 3) (hb1 : -3 < b) (hb2 : b < 3)
    (p : ℝ × ℝ) : max |(rotSqAux a b p).1| |(rotSqAux a b p).2| = max |p.1| |p.2| := by
  dsimp only [rotSqAux]
  set r := max |p.1| |p.2|
  split_ifs with hr
  · simp only [abs_zero, max_self, hr]
  · have hr_pos : 0 < r := lt_of_le_of_ne (le_trans (abs_nonneg _) (le_max_left _ _)) (Ne.symm hr)
    have hu : |p.1 / r| ≤ 1 := by
      rw [abs_div, abs_of_pos hr_pos, div_le_one hr_pos]; exact le_max_left _ _
    have hv : |p.2 / r| ≤ 1 := by
      rw [abs_div, abs_of_pos hr_pos, div_le_one hr_pos]; exact le_max_right _ _
    have hs := toParam_mem_Icc hu hv
    have hs' := pl3_mem_Icc ha1 ha2 hb1 hb2 hs.1 hs.2
    have he := edgePt_norm_eq_one hs'.1 hs'.2
    change max |r * (edgePt _).1| |r * (edgePt _).2| = r
    rw [abs_mul, abs_mul, abs_of_pos hr_pos, ← mul_max_of_nonneg _ _ hr_pos.le, he, mul_one]

private lemma rotSqAux_eq_self_of_diag {a b : ℝ} (ha1 : -3 < a) (ha2 : a < 3)
    {p : ℝ × ℝ} (hp : p.1 = -|p.2|) : rotSqAux a b p = p := by
  dsimp only [rotSqAux]
  set r := max |p.1| |p.2|
  split_ifs with hr
  · have h1 : |p.1| = 0 := le_antisymm ((le_max_left _ _).trans_eq hr) (abs_nonneg _)
    have h2 : |p.2| = 0 := le_antisymm ((le_max_right _ _).trans_eq hr) (abs_nonneg _)
    ext <;> simp [abs_eq_zero.1 h1, abs_eq_zero.1 h2]
  · have hr_eq : r = |p.2| := by
      change max |p.1| |p.2| = |p.2|
      rw [hp, abs_neg, abs_abs, max_self]
    have hr_pos : 0 < r := lt_of_le_of_ne (le_trans (abs_nonneg _) (le_max_left _ _)) (Ne.symm hr)
    have hp2_ne : p.2 ≠ 0 := fun h0 ↦ hr (by rw [hr_eq, h0, abs_zero])
    have hu : p.1 / r = -1 := by
      rw [hp, hr_eq, neg_div, div_self (abs_pos.2 hp2_ne).ne']
    have hv_abs : |p.2 / r| = 1 := by
      rw [abs_div, abs_of_pos hr_pos, hr_eq, div_self (abs_pos.2 hp2_ne).ne']
    rcases eq_or_eq_neg_of_abs_eq hv_abs with hv | hv
    · have hs : (2 - p.1 / r) * (p.2 / r) = 3 := by rw [hu, hv]; ring
      have hpl : pl3 a b 3 = 3 := pl3_three ha2
      have hp2_eq : p.2 = r := by
        have := congrArg (· * r) hv
        rwa [div_mul_cancel₀ _ hr_pos.ne', one_mul] at this
      ext
      · change r * (edgePt (pl3 a b ((2 - p.1 / r) * (p.2 / r)))).1 = p.1
        rw [hs, hpl, edgePt]; norm_num; rw [hp, ← hr_eq]
      · change r * (edgePt (pl3 a b ((2 - p.1 / r) * (p.2 / r)))).2 = p.2
        rw [hs, hpl, edgePt]; norm_num; exact hp2_eq.symm
    · have hs : (2 - p.1 / r) * (p.2 / r) = -3 := by rw [hu, hv]; ring
      have hpl : pl3 a b (-3) = -3 := pl3_neg_three ha1
      have hp2_eq : p.2 = -r := by
        have := congrArg (· * r) hv
        rw [div_mul_cancel₀ _ hr_pos.ne'] at this
        linarith
      ext
      · change r * (edgePt (pl3 a b ((2 - p.1 / r) * (p.2 / r)))).1 = p.1
        rw [hs, hpl, edgePt]; norm_num; rw [hp, ← hr_eq]
      · change r * (edgePt (pl3 a b ((2 - p.1 / r) * (p.2 / r)))).2 = p.2
        rw [hs, hpl, edgePt]; norm_num; exact hp2_eq.symm

private lemma continuous_rotSqAux_param {α : Type*} [TopologicalSpace α]
    {a b : α → ℝ} {p : α → ℝ × ℝ}
    (ha : Continuous a) (hb : Continuous b) (hp : Continuous p)
    (ha1 : ∀ x, -3 < a x) (ha2 : ∀ x, a x < 3)
    (hb1 : ∀ x, -3 < b x) (hb2 : ∀ x, b x < 3) :
    Continuous (fun x ↦ rotSqAux (a x) (b x) (p x)) := by
  rw [continuous_iff_continuousAt]
  intro x₀
  set rFun : α → ℝ := fun x ↦ max |(p x).1| |(p x).2|
  have hrFun_cont : Continuous rFun :=
    ((continuous_fst.comp hp).abs).max ((continuous_snd.comp hp).abs)
  by_cases hr0 : rFun x₀ = 0
  · rw [Metric.continuousAt_iff']
    intro ε hε
    have hval : rotSqAux (a x₀) (b x₀) (p x₀) = (0, 0) := by
      simp only [rotSqAux, ite_eq_left_iff, Prod.mk.injEq, mul_eq_zero, rFun] at hr0 ⊢
      simp only [hr0, not_true_eq_false, div_zero, sub_zero, mul_zero, true_or, and_self,
          implies_true]
    have hnhd : {x : α | rFun x < ε} ∈ 𝓝 x₀ :=
      (isOpen_lt hrFun_cont continuous_const).mem_nhds (by simpa [hr0] using hε)
    filter_upwards [hnhd] with x hx
    rw [hval, Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_zero, sub_zero]
    rw [rotSqAux_norm (ha1 x) (ha2 x) (hb1 x) (hb2 x) (p x)]
    exact hx
  · have hr_pos : 0 < rFun x₀ :=
      lt_of_le_of_ne (le_trans (abs_nonneg _) (le_max_left _ _)) (Ne.symm hr0)
    have hopen : {x : α | 0 < rFun x} ∈ 𝓝 x₀ :=
      (isOpen_lt continuous_const hrFun_cont).mem_nhds hr_pos
    let g : α → ℝ × ℝ := fun x ↦
      let r := rFun x
      let s := pl3 (a x) (b x) ((2 - (p x).1 / r) * ((p x).2 / r))
      let e := edgePt s
      (r * e.1, r * e.2)
    have hg_at : ContinuousAt g x₀ := by
      have hp1 : ContinuousAt (fun x ↦ (p x).1 / rFun x) x₀ :=
        (continuous_fst.comp hp).continuousAt.div hrFun_cont.continuousAt hr0
      have hp2 : ContinuousAt (fun x ↦ (p x).2 / rFun x) x₀ :=
        (continuous_snd.comp hp).continuousAt.div hrFun_cont.continuousAt hr0
      have hs0 : ContinuousAt (fun x ↦ (2 - (p x).1 / rFun x) * ((p x).2 / rFun x)) x₀ :=
        (continuousAt_const.sub hp1).mul hp2
      have hpl_cont : Continuous (fun q : α × ℝ ↦ pl3 (a q.1) (b q.1) q.2) :=
        continuous_pl3_param (ha.comp continuous_fst) (hb.comp continuous_fst) continuous_snd
          (fun q ↦ ha1 q.1) (fun q ↦ ha2 q.1)
      have hs : ContinuousAt (fun x ↦ pl3 (a x) (b x) ((2 - (p x).1 / rFun x) * ((p x).2 / rFun x)))
          x₀ :=
        (hpl_cont.continuousAt).comp (continuousAt_id.prodMk hs0)
      have he : ContinuousAt (fun x ↦ edgePt (pl3 (a x) (b x)
          ((2 - (p x).1 / rFun x) * ((p x).2 / rFun x)))) x₀ :=
        continuous_edgePt.continuousAt.comp hs
      exact (hrFun_cont.continuousAt.mul (continuous_fst.continuousAt.comp he)).prodMk
        (hrFun_cont.continuousAt.mul (continuous_snd.continuousAt.comp he))
    refine hg_at.congr ?_
    filter_upwards [hopen] with x hx
    simp only [rotSqAux, hx.ne', ↓reduceIte, g, rFun]

/-- Piecewise-linear radial homeomorphism of `[-1, 1]²` (and of `ℝ²`) fixing the left triangle
`{p | p.1 ≤ -|p.2|}` pointwise and shifting the remaining three boundary edges by `pl3 a b`. -/
private def rotSq (a b : ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  if p.1 ≤ -|p.2| then p else rotSqAux a b p

private lemma continuous_rotSq_param {α : Type*} [TopologicalSpace α]
    {a b : α → ℝ} {p : α → ℝ × ℝ}
    (ha : Continuous a) (hb : Continuous b) (hp : Continuous p)
    (ha1 : ∀ x, -3 < a x) (ha2 : ∀ x, a x < 3)
    (hb1 : ∀ x, -3 < b x) (hb2 : ∀ x, b x < 3) :
    Continuous (fun x ↦ rotSq (a x) (b x) (p x)) := by
  refine Continuous.if_le hp (continuous_rotSqAux_param ha hb hp ha1 ha2 hb1 hb2)
    (continuous_fst.comp hp) ((continuous_snd.comp hp).abs.neg) fun x hx ↦ ?_
  exact (rotSqAux_eq_self_of_diag (ha1 x) (ha2 x) hx).symm

private lemma rotSq_norm {a b : ℝ} (ha1 : -3 < a) (ha2 : a < 3) (hb1 : -3 < b) (hb2 : b < 3)
    (p : ℝ × ℝ) : max |(rotSq a b p).1| |(rotSq a b p).2| = max |p.1| |p.2| := by
  unfold rotSq
  split_ifs
  · rfl
  · exact rotSqAux_norm ha1 ha2 hb1 hb2 p

private lemma max_div_eq_one {u v : ℝ} (hr : 0 < max |u| |v|) :
    max (|u / (max |u| |v|)|) (|v / (max |u| |v|)|) = 1 := by
  set r := max |u| |v|
  rw [abs_div, abs_div, abs_of_pos hr, div_eq_mul_inv, div_eq_mul_inv,
    ← max_mul_of_nonneg _ _ (inv_nonneg.2 hr.le), mul_inv_cancel₀ hr.ne']

private lemma rotSq_self {a : ℝ} (ha1 : -3 < a) (ha2 : a < 3) (p : ℝ × ℝ) :
    rotSq a a p = p := by
  unfold rotSq
  split_ifs with h
  · rfl
  · push Not at h
    dsimp only [rotSqAux]
    set r := max |p.1| |p.2|
    have hr_pos : 0 < r := by
      have h0 : r ≠ 0 := by
        intro hr0
        have h1 : |p.1| = 0 := le_antisymm ((le_max_left _ _).trans_eq hr0) (abs_nonneg _)
        have h2 : |p.2| = 0 := le_antisymm ((le_max_right _ _).trans_eq hr0) (abs_nonneg _)
        rw [abs_eq_zero.1 h1, abs_eq_zero.1 h2, abs_zero, neg_zero] at h
        exact lt_irrefl 0 h
      exact lt_of_le_of_ne (le_trans (abs_nonneg _) (le_max_left _ _)) (Ne.symm h0)
    simp only [hr_pos.ne', ↓reduceIte, pl3_self ha1 ha2]
    have hnorm : max |p.1 / r| |p.2 / r| = 1 := max_div_eq_one hr_pos
    have hu : -|p.2 / r| ≤ p.1 / r := by
      rw [abs_div, abs_of_pos hr_pos, ← neg_div]
      exact div_le_div_of_nonneg_right h.le hr_pos.le
    rw [edgePt_toParam hnorm hu]
    ext <;> exact mul_div_cancel₀ _ hr_pos.ne'

private lemma rotSq_gt_diag {a b : ℝ} (ha1 : -3 < a) (ha2 : a < 3) (hb1 : -3 < b) (hb2 : b < 3)
    {p : ℝ × ℝ} (hp : -|p.2| < p.1) : -|(rotSq a b p).2| < (rotSq a b p).1 := by
  have hnot : ¬(p.1 ≤ -|p.2|) := not_le.2 hp
  simp only [rotSq, hnot, ↓reduceIte, rotSqAux]
  set r := max |p.1| |p.2|
  have hr_pos : 0 < r := by
    have h0 : r ≠ 0 := by
      intro hr0
      have h1 : |p.1| = 0 := le_antisymm ((le_max_left _ _).trans_eq hr0) (abs_nonneg _)
      have h2 : |p.2| = 0 := le_antisymm ((le_max_right _ _).trans_eq hr0) (abs_nonneg _)
      rw [abs_eq_zero.1 h1, abs_eq_zero.1 h2, abs_zero, neg_zero] at hp
      exact lt_irrefl 0 hp
    exact lt_of_le_of_ne (le_trans (abs_nonneg _) (le_max_left _ _)) (Ne.symm h0)
  simp only [hr_pos.ne', ↓reduceIte]
  have hnorm : max |p.1 / r| |p.2 / r| = 1 := max_div_eq_one hr_pos
  have hu : -|p.2 / r| < p.1 / r := by
    rw [abs_div, abs_of_pos hr_pos, ← neg_div]
    exact div_lt_div_of_pos_right hp hr_pos
  have hs := toParam_mem_Ioo hnorm hu
  have hs' := pl3_mem_Ioo ha1 ha2 hb1 hb2 hs.1 hs.2
  set e := edgePt (pl3 a b ((2 - p.1 / r) * (p.2 / r)))
  have he1 : -1 < e.1 := edgePt_fst_gt_neg_one hs'.1 hs'.2
  have he_norm : max |e.1| |e.2| = 1 := edgePt_norm_eq_one hs'.1.le hs'.2.le
  have he_gt : -|e.2| < e.1 := by
    rcases max_choice |e.1| |e.2| with hmax | hmax
    · have h1 : |e.1| = 1 := hmax.symm.trans he_norm
      rcases eq_or_eq_neg_of_abs_eq h1 with h1' | h1'
      · linarith [abs_nonneg e.2]
      · linarith
    · have h2 : |e.2| = 1 := hmax.symm.trans he_norm
      linarith
  change -|r * e.2| < r * e.1
  rw [abs_mul, abs_of_pos hr_pos]
  nlinarith

private lemma rotSq_inv {a b : ℝ} (ha1 : -3 < a) (ha2 : a < 3) (hb1 : -3 < b) (hb2 : b < 3)
    (p : ℝ × ℝ) : rotSq b a (rotSq a b p) = p := by
  by_cases hp : p.1 ≤ -|p.2|
  · simp only [rotSq, hp, ↓reduceIte]
  · push Not at hp
    have hq : -|(rotSq a b p).2| < (rotSq a b p).1 := rotSq_gt_diag ha1 ha2 hb1 hb2 hp
    have hnot_p : ¬(p.1 ≤ -|p.2|) := not_le.2 hp
    have hnot_q : ¬((rotSq a b p).1 ≤ -|(rotSq a b p).2|) := not_le.2 hq
    set r := max |p.1| |p.2|
    have hr_pos : 0 < r := by
      have h0 : r ≠ 0 := by
        intro hr0
        have h1 : |p.1| = 0 := le_antisymm ((le_max_left _ _).trans_eq hr0) (abs_nonneg _)
        have h2 : |p.2| = 0 := le_antisymm ((le_max_right _ _).trans_eq hr0) (abs_nonneg _)
        rw [abs_eq_zero.1 h1, abs_eq_zero.1 h2, abs_zero, neg_zero] at hp
        exact lt_irrefl 0 hp
      exact lt_of_le_of_ne (le_trans (abs_nonneg _) (le_max_left _ _)) (Ne.symm h0)
    have hnorm_q : max |(rotSq a b p).1| |(rotSq a b p).2| = r := rotSq_norm ha1 ha2 hb1 hb2 p
    have hnorm_p : max |p.1 / r| |p.2 / r| = 1 := max_div_eq_one hr_pos
    have hu : -|p.2 / r| < p.1 / r := by
      rw [abs_div, abs_of_pos hr_pos, ← neg_div]
      exact div_lt_div_of_pos_right hp hr_pos
    have hq_eq : rotSq a b p = (r * (edgePt (pl3 a b ((2 - p.1 / r) * (p.2 / r)))).1,
        r * (edgePt (pl3 a b ((2 - p.1 / r) * (p.2 / r)))).2) := by
      simp only [rotSq, hnot_p, ↓reduceIte, rotSqAux, hr_pos.ne', r]
    conv_lhs => rw [rotSq, ite_eq_right hnot_q, rotSqAux]
    dsimp only
    rw [hnorm_q, ite_eq_right hr_pos.ne', hq_eq]
    dsimp only
    rw [mul_div_cancel_left₀ _ hr_pos.ne', mul_div_cancel_left₀ _ hr_pos.ne',
      toParam_edgePt, pl3_inv ha1 ha2 hb1 hb2, edgePt_toParam hnorm_p hu.le]
    ext <;> exact mul_div_cancel₀ _ hr_pos.ne'

private lemma rotSq_fst_gt_neg_one {a b : ℝ} (ha1 : -3 < a) (ha2 : a < 3) (hb1 : -3 < b)
    (hb2 : b < 3) {p : ℝ × ℝ} (hnorm : max |p.1| |p.2| ≤ 1) (hp1 : -1 < p.1) :
    -1 < (rotSq a b p).1 := by
  by_cases h : p.1 ≤ -|p.2|
  · simp only [rotSq, h, ↓reduceIte, hp1]
  · push Not at h
    have hq := rotSq_gt_diag ha1 ha2 hb1 hb2 h
    have hqn : max |(rotSq a b p).1| |(rotSq a b p).2| ≤ 1 := by
      rw [rotSq_norm ha1 ha2 hb1 hb2 p]; exact hnorm
    have hq2 : |(rotSq a b p).2| ≤ 1 := (le_max_right _ _).trans hqn
    linarith

private lemma rotSq_right_edge {y : ℝ} (hy : |y| ≤ 1) :
    -1 < (rotSq (-1) 2 (1, y)).1 ∧ (rotSq (-1) 2 (1, y)).1 < 1 := by
  have hgt : -|y| < (1 : ℝ) := by linarith [abs_nonneg y]
  have hnot : ¬((1 : ℝ) ≤ -|y|) := not_le.2 hgt
  have hmax : max |(1 : ℝ)| |y| = 1 := by rw [abs_one]; exact max_eq_left hy
  simp only [rotSq, hnot, ↓reduceIte, rotSqAux, hmax, one_ne_zero, ↓reduceIte, div_one, one_mul]
  have hs : (2 - (1 : ℝ)) * y = y := by ring
  rw [hs]
  have hy1 : -1 ≤ y ∧ y ≤ 1 := abs_le.1 hy
  have hpl_ge : 2 ≤ pl3 (-1) 2 y := by
    unfold pl3
    split_ifs with h
    · have : y = -1 := le_antisymm h hy1.1
      subst this; norm_num
    · have : 0 ≤ (y - (-1)) * (3 - 2) / (3 - (-1)) := by linarith
      linarith
  have hpl_le : pl3 (-1) 2 y ≤ 5 / 2 := by
    unfold pl3
    split_ifs with h
    · have : y = -1 := le_antisymm h hy1.1
      subst this; norm_num
    · linarith
  dsimp only [edgePt]
  have habs : |pl3 (-1) 2 y| = pl3 (-1) 2 y := abs_of_nonneg (by linarith)
  rw [habs, min_eq_right (by linarith)]
  exact ⟨by linarith, by linarith⟩

/-- Raw real-valued formula for the boundary-pushing homeomorphism on `[0, 1]²` parametrized by
`a, b ∈ (-3, 3)` and strip half-width `ε ∈ (0, 1/4)`. -/
private def pushSquareRaw (ε a b : ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  if p.1 ≤ 2 * ε then
    let q := rotSq a b ((ε - p.1) / ε, 2 * p.2 - 1)
    (ε - ε * q.1, (q.2 + 1) / 2)
  else if p.1 ≤ 1 - 2 * ε then p
  else
    let q := rotSq a b ((p.1 - (1 - ε)) / ε, 2 * p.2 - 1)
    ((1 - ε) + ε * q.1, (q.2 + 1) / 2)

private lemma pushSquareRaw_mem_unit {ε a b : ℝ} (hε0 : 0 < ε) (hε4 : ε < 1 / 4)
    (ha1 : -3 < a) (ha2 : a < 3) (hb1 : -3 < b) (hb2 : b < 3)
    {p : ℝ × ℝ} (hx0 : 0 ≤ p.1) (hx1 : p.1 ≤ 1) (hy0 : 0 ≤ p.2) (hy1 : p.2 ≤ 1) :
    (0 ≤ (pushSquareRaw ε a b p).1 ∧ (pushSquareRaw ε a b p).1 ≤ 1) ∧
    (0 ≤ (pushSquareRaw ε a b p).2 ∧ (pushSquareRaw ε a b p).2 ≤ 1) := by
  have hy_abs : |2 * p.2 - 1| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
  unfold pushSquareRaw
  split_ifs with h1 h2
  · have hu : |(ε - p.1) / ε| ≤ 1 := by
      rw [abs_div, abs_of_pos hε0, div_le_one hε0]
      exact abs_le.2 ⟨by linarith, by linarith⟩
    have hq_norm : max |(rotSq a b ((ε - p.1) / ε, 2 * p.2 - 1)).1|
        |(rotSq a b ((ε - p.1) / ε, 2 * p.2 - 1)).2| ≤ 1 := by
      rw [rotSq_norm ha1 ha2 hb1 hb2]
      exact max_le hu hy_abs
    have hq1 : -1 ≤ (rotSq a b _).1 ∧ (rotSq a b _).1 ≤ 1 :=
      abs_le.1 ((le_max_left _ _).trans hq_norm)
    have hq2 : -1 ≤ (rotSq a b _).2 ∧ (rotSq a b _).2 ≤ 1 :=
      abs_le.1 ((le_max_right _ _).trans hq_norm)
    exact ⟨⟨by nlinarith, by nlinarith⟩, ⟨by linarith, by linarith⟩⟩
  · exact ⟨⟨hx0, hx1⟩, ⟨hy0, hy1⟩⟩
  · have hu : |(p.1 - (1 - ε)) / ε| ≤ 1 := by
      rw [abs_div, abs_of_pos hε0, div_le_one hε0]
      exact abs_le.2 ⟨by linarith, by linarith⟩
    have hq_norm : max |(rotSq a b ((p.1 - (1 - ε)) / ε, 2 * p.2 - 1)).1|
        |(rotSq a b ((p.1 - (1 - ε)) / ε, 2 * p.2 - 1)).2| ≤ 1 := by
      rw [rotSq_norm ha1 ha2 hb1 hb2]
      exact max_le hu hy_abs
    have hq1 : -1 ≤ (rotSq a b _).1 ∧ (rotSq a b _).1 ≤ 1 :=
      abs_le.1 ((le_max_left _ _).trans hq_norm)
    have hq2 : -1 ≤ (rotSq a b _).2 ∧ (rotSq a b _).2 ≤ 1 :=
      abs_le.1 ((le_max_right _ _).trans hq_norm)
    exact ⟨⟨by nlinarith, by nlinarith⟩, ⟨by linarith, by linarith⟩⟩

private lemma pushSquareRaw_inv {ε a b : ℝ} (hε0 : 0 < ε) (hε4 : ε < 1 / 4)
    (ha1 : -3 < a) (ha2 : a < 3) (hb1 : -3 < b) (hb2 : b < 3)
    {p : ℝ × ℝ} (hx0 : 0 ≤ p.1) (hx1 : p.1 ≤ 1) (hy0 : 0 ≤ p.2) (hy1 : p.2 ≤ 1) :
    pushSquareRaw ε b a (pushSquareRaw ε a b p) = p := by
  have hy_abs : |2 * p.2 - 1| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
  by_cases h1 : p.1 ≤ 2 * ε
  · have hu : |(ε - p.1) / ε| ≤ 1 := by
      rw [abs_div, abs_of_pos hε0, div_le_one hε0]
      exact abs_le.2 ⟨by linarith, by linarith⟩
    set q := rotSq a b ((ε - p.1) / ε, 2 * p.2 - 1)
    have hq_norm : max |q.1| |q.2| ≤ 1 := by
      rw [rotSq_norm ha1 ha2 hb1 hb2]; exact max_le hu hy_abs
    have hq1 : -1 ≤ q.1 ∧ q.1 ≤ 1 := abs_le.1 ((le_max_left _ _).trans hq_norm)
    have hx' : ε - ε * q.1 ≤ 2 * ε := by nlinarith
    have hstep1 : pushSquareRaw ε a b p = (ε - ε * q.1, (q.2 + 1) / 2) := by
      simp only [pushSquareRaw, h1, ↓reduceIte, q]
    rw [hstep1]
    simp only [pushSquareRaw, hx', ↓reduceIte]
    have harg1 : (ε - (ε - ε * q.1)) / ε = q.1 := by field_simp [hε0.ne']; ring
    have harg2 : 2 * ((q.2 + 1) / 2) - 1 = q.2 := by ring
    rw [harg1, harg2, rotSq_inv ha1 ha2 hb1 hb2]
    ext
    · dsimp only; field_simp [hε0.ne']; ring
    · dsimp only; ring
  · push Not at h1
    by_cases h2 : p.1 ≤ 1 - 2 * ε
    · have hnot1 : ¬(p.1 ≤ 2 * ε) := not_le.2 h1
      simp only [pushSquareRaw, hnot1, ↓reduceIte, h2]
    · push Not at h2
      have hnot1 : ¬(p.1 ≤ 2 * ε) := not_le.2 h1
      have hnot2 : ¬(p.1 ≤ 1 - 2 * ε) := not_le.2 h2
      have hu : |(p.1 - (1 - ε)) / ε| ≤ 1 := by
        rw [abs_div, abs_of_pos hε0, div_le_one hε0]
        exact abs_le.2 ⟨by linarith, by linarith⟩
      have hu_gt : -1 < (p.1 - (1 - ε)) / ε := by
        rw [lt_div_iff₀ hε0]; linarith
      set q := rotSq a b ((p.1 - (1 - ε)) / ε, 2 * p.2 - 1)
      have hq1_gt : -1 < q.1 :=
        rotSq_fst_gt_neg_one ha1 ha2 hb1 hb2 (max_le hu hy_abs) hu_gt
      have hx'_gt2 : 1 - 2 * ε < (1 - ε) + ε * q.1 := by nlinarith
      have hx'_gt1 : 2 * ε < (1 - ε) + ε * q.1 := by linarith
      have hstep1 : pushSquareRaw ε a b p = ((1 - ε) + ε * q.1, (q.2 + 1) / 2) := by
        simp only [pushSquareRaw, hnot1, ↓reduceIte, hnot2, q]
      rw [hstep1]
      simp only [pushSquareRaw, not_le.2 hx'_gt1, not_le.2 hx'_gt2, ↓reduceIte]
      have harg1 : ((1 - ε) + ε * q.1 - (1 - ε)) / ε = q.1 := by
        field_simp [hε0.ne']; ring
      have harg2 : 2 * ((q.2 + 1) / 2) - 1 = q.2 := by ring
      rw [harg1, harg2, rotSq_inv ha1 ha2 hb1 hb2]
      ext
      · dsimp only; field_simp [hε0.ne']; ring
      · dsimp only; ring

private lemma pushSquareRaw_self {ε a : ℝ} (hε0 : 0 < ε) (ha1 : -3 < a) (ha2 : a < 3)
    (p : ℝ × ℝ) : pushSquareRaw ε a a p = p := by
  unfold pushSquareRaw
  split_ifs
  · simp only [rotSq_self ha1 ha2]; ext <;> [field_simp [hε0.ne']; skip] <;> ring
  · rfl
  · simp only [rotSq_self ha1 ha2]; ext <;> [field_simp [hε0.ne']; skip] <;> ring

private lemma pushSquareRaw_fst_dist {ε a b : ℝ} (hε0 : 0 < ε)
    (ha1 : -3 < a) (ha2 : a < 3) (hb1 : -3 < b) (hb2 : b < 3)
    {p : ℝ × ℝ} (hx0 : 0 ≤ p.1) (hx1 : p.1 ≤ 1) (hy0 : 0 ≤ p.2) (hy1 : p.2 ≤ 1) :
    |(pushSquareRaw ε a b p).1 - p.1| ≤ 2 * ε := by
  have hy_abs : |2 * p.2 - 1| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
  unfold pushSquareRaw
  split_ifs with h1 h2
  · have hu : |(ε - p.1) / ε| ≤ 1 := by
      rw [abs_div, abs_of_pos hε0, div_le_one hε0]
      exact abs_le.2 ⟨by linarith, by linarith⟩
    have hq_norm : max |(rotSq a b ((ε - p.1) / ε, 2 * p.2 - 1)).1|
        |(rotSq a b ((ε - p.1) / ε, 2 * p.2 - 1)).2| ≤ 1 := by
      rw [rotSq_norm ha1 ha2 hb1 hb2]; exact max_le hu hy_abs
    have hq1 : -1 ≤ (rotSq a b _).1 ∧ (rotSq a b _).1 ≤ 1 :=
      abs_le.1 ((le_max_left _ _).trans hq_norm)
    exact abs_le.2 ⟨by nlinarith, by nlinarith⟩
  · rw [sub_self, abs_zero]; linarith
  · have hu : |(p.1 - (1 - ε)) / ε| ≤ 1 := by
      rw [abs_div, abs_of_pos hε0, div_le_one hε0]
      exact abs_le.2 ⟨by linarith, by linarith⟩
    have hq_norm : max |(rotSq a b ((p.1 - (1 - ε)) / ε, 2 * p.2 - 1)).1|
        |(rotSq a b ((p.1 - (1 - ε)) / ε, 2 * p.2 - 1)).2| ≤ 1 := by
      rw [rotSq_norm ha1 ha2 hb1 hb2]; exact max_le hu hy_abs
    have hq1 : -1 ≤ (rotSq a b _).1 ∧ (rotSq a b _).1 ≤ 1 :=
      abs_le.1 ((le_max_left _ _).trans hq_norm)
    exact abs_le.2 ⟨by nlinarith, by nlinarith⟩

private lemma pushSquareRaw_fix_mid {ε a b : ℝ} (hε0 : 0 < ε)
    {p : ℝ × ℝ} (hx1 : 2 * ε ≤ p.1) (hx2 : p.1 ≤ 1 - 2 * ε) (hy0 : 0 ≤ p.2) (hy1 : p.2 ≤ 1) :
    pushSquareRaw ε a b p = p := by
  have hy_abs : |2 * p.2 - 1| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
  unfold pushSquareRaw
  split_ifs with h1
  · have hxeq : p.1 = 2 * ε := le_antisymm h1 hx1
    have hu : (ε - p.1) / ε = -1 := by rw [hxeq]; field_simp [hε0.ne']; ring
    have hdiag : (-1 : ℝ) ≤ -|2 * p.2 - 1| := by linarith
    rw [hu]
    simp only [rotSq, hdiag, ↓reduceIte]
    ext
    · rw [hxeq]; ring
    · ring
  · rfl

private lemma pushSquareRaw_zero_edge {ε : ℝ} (hε0 : 0 < ε) (hε4 : ε < 1 / 4)
    {y : ℝ} (hy0 : 0 ≤ y) (hy1 : y ≤ 1) :
    0 < (pushSquareRaw ε (-1) 2 (0, y)).1 ∧ (pushSquareRaw ε (-1) 2 (0, y)).1 < 1 := by
  have hy_abs : |2 * y - 1| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
  have h1 : (0 : ℝ) ≤ 2 * ε := by linarith
  simp only [pushSquareRaw, h1, ↓reduceIte, sub_zero, div_self hε0.ne']
  have hr := rotSq_right_edge hy_abs
  exact ⟨by nlinarith, by nlinarith⟩

private lemma pushSquareRaw_one_edge {ε : ℝ} (hε0 : 0 < ε) (hε4 : ε < 1 / 4)
    {y : ℝ} (hy0 : 0 ≤ y) (hy1 : y ≤ 1) :
    0 < (pushSquareRaw ε (-1) 2 (1, y)).1 ∧ (pushSquareRaw ε (-1) 2 (1, y)).1 < 1 := by
  have hy_abs : |2 * y - 1| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
  have h1 : ¬((1 : ℝ) ≤ 2 * ε) := by linarith
  have h2 : ¬((1 : ℝ) ≤ 1 - 2 * ε) := by linarith
  simp only [pushSquareRaw, h1, h2, ↓reduceIte]
  have hu : (1 - (1 - ε)) / ε = 1 := by field_simp [hε0.ne']; ring
  rw [hu]
  have hr := rotSq_right_edge hy_abs
  exact ⟨by nlinarith, by nlinarith⟩

private lemma continuous_pushSquareRaw_param {α : Type*} [TopologicalSpace α]
    {ε : ℝ} (hε0 : 0 < ε) (hε4 : ε < 1 / 4)
    {a b : α → ℝ} {p : α → I × I}
    (ha : Continuous a) (hb : Continuous b) (hp : Continuous p)
    (ha1 : ∀ x, -3 < a x) (ha2 : ∀ x, a x < 3)
    (hb1 : ∀ x, -3 < b x) (hb2 : ∀ x, b x < 3) :
    Continuous (fun x ↦ pushSquareRaw ε (a x) (b x) ((p x).1, (p x).2)) := by
  have hp1 : Continuous (fun x ↦ ((p x).1 : ℝ)) :=
    continuous_subtypeVal.comp (continuous_fst.comp hp)
  have hp2 : Continuous (fun x ↦ ((p x).2 : ℝ)) :=
    continuous_subtypeVal.comp (continuous_snd.comp hp)
  have hL : Continuous (fun x ↦
      let q := rotSq (a x) (b x) ((ε - (p x).1) / ε, 2 * (p x).2 - 1)
      (ε - ε * q.1, (q.2 + 1) / 2)) := by
    have harg : Continuous (fun x ↦ ((ε - ((p x).1 : ℝ)) / ε, 2 * ((p x).2 : ℝ) - 1)) :=
      ((continuous_const.sub hp1).div_const ε).prodMk
        ((continuous_const.mul hp2).sub continuous_const)
    have hq := continuous_rotSq_param ha hb harg ha1 ha2 hb1 hb2
    exact (continuous_const.sub (continuous_const.mul (continuous_fst.comp hq))).prodMk
      (((continuous_snd.comp hq).add continuous_const).div_const 2)
  have hR : Continuous (fun x ↦
      let q := rotSq (a x) (b x) (((p x).1 - (1 - ε)) / ε, 2 * (p x).2 - 1)
      ((1 - ε) + ε * q.1, (q.2 + 1) / 2)) := by
    have harg : Continuous (fun x ↦ ((((p x).1 : ℝ) - (1 - ε)) / ε, 2 * ((p x).2 : ℝ) - 1)) :=
      ((hp1.sub continuous_const).div_const ε).prodMk
        ((continuous_const.mul hp2).sub continuous_const)
    have hq := continuous_rotSq_param ha hb harg ha1 ha2 hb1 hb2
    exact (continuous_const.add (continuous_const.mul (continuous_fst.comp hq))).prodMk
      (((continuous_snd.comp hq).add continuous_const).div_const 2)
  have hM : Continuous (fun x ↦ (((p x).1 : ℝ), ((p x).2 : ℝ))) := hp1.prodMk hp2
  have hMR : Continuous (fun x ↦
      if ((p x).1 : ℝ) ≤ 1 - 2 * ε then (((p x).1 : ℝ), ((p x).2 : ℝ))
      else
        let q := rotSq (a x) (b x) (((p x).1 - (1 - ε)) / ε, 2 * (p x).2 - 1)
        ((1 - ε) + ε * q.1, (q.2 + 1) / 2)) := by
    refine Continuous.if_le hM hR hp1 continuous_const fun x hx ↦ ?_
    have hy_abs : |2 * ((p x).2 : ℝ) - 1| ≤ 1 :=
      abs_le.2 ⟨by linarith [unitInterval.nonneg (p x).2],
        by linarith [unitInterval.le_one (p x).2]⟩
    have hu : (((p x).1 : ℝ) - (1 - ε)) / ε = -1 := by rw [hx]; field_simp [hε0.ne']; ring
    have hdiag : (-1 : ℝ) ≤ -|2 * ((p x).2 : ℝ) - 1| := by linarith
    rw [hu]
    simp only [rotSq, hdiag, ↓reduceIte]
    ext
    · rw [hx]; ring
    · ring
  refine Continuous.if_le hL hMR hp1 continuous_const fun x hx ↦ ?_
  have hx' : ((p x).1 : ℝ) = 2 * ε := hx
  have hlt : ((p x).1 : ℝ) ≤ 1 - 2 * ε := by linarith
  simp only [hlt, ↓reduceIte]
  have hy_abs : |2 * ((p x).2 : ℝ) - 1| ≤ 1 :=
    abs_le.2 ⟨by linarith [unitInterval.nonneg (p x).2], by linarith [unitInterval.le_one (p x).2]⟩
  have hu : (ε - ((p x).1 : ℝ)) / ε = -1 := by rw [hx']; field_simp [hε0.ne']; ring
  have hdiag : (-1 : ℝ) ≤ -|2 * ((p x).2 : ℝ) - 1| := by linarith
  rw [hu]
  simp only [rotSq, hdiag, ↓reduceIte]
  ext
  · rw [hx']; ring
  · ring

/-- The boundary-pushing isotopy `pushSquare ε t : (I × I) ≃ₜ (I × I)` on the unit square,
fixing `[2ε, 1 - 2ε] × [0, 1]` pointwise, moving the first coordinate by at most `2ε`, equal to
the identity at `t = 0`, and pushing `{0, 1} × [0, 1]` into `(0, 1) × [0, 1]` at `t = 1`. -/
private def pushSquare (ε : ℝ) (hε0 : 0 < ε) (hε4 : ε < 1 / 4) (t : I) : (I × I) ≃ₜ (I × I) :=
  let b : ℝ := 3 * (t : ℝ) - 1
  have hb1 : -3 < b := by linarith [unitInterval.nonneg t]
  have hb2 : b < 3 := by linarith [unitInterval.le_one t]
  let fwd : I × I → I × I := fun p ↦
    let q := pushSquareRaw ε (-1) b (p.1, p.2)
    have hmem := pushSquareRaw_mem_unit hε0 hε4 (by norm_num) (by norm_num) hb1 hb2
      (unitInterval.nonneg p.1) (unitInterval.le_one p.1)
      (unitInterval.nonneg p.2) (unitInterval.le_one p.2)
    (⟨q.1, hmem.1⟩, ⟨q.2, hmem.2⟩)
  let inv : I × I → I × I := fun p ↦
    let q := pushSquareRaw ε b (-1) (p.1, p.2)
    have hmem := pushSquareRaw_mem_unit hε0 hε4 hb1 hb2 (by norm_num) (by norm_num)
      (unitInterval.nonneg p.1) (unitInterval.le_one p.1)
      (unitInterval.nonneg p.2) (unitInterval.le_one p.2)
    (⟨q.1, hmem.1⟩, ⟨q.2, hmem.2⟩)
  { toFun := fwd
    invFun := inv
    left_inv := fun p ↦ by
      have h := pushSquareRaw_inv hε0 hε4 (a := -1) (b := b) (p := ((p.1 : ℝ), (p.2 : ℝ)))
        (by norm_num) (by norm_num) hb1 hb2
        (unitInterval.nonneg p.1) (unitInterval.le_one p.1)
        (unitInterval.nonneg p.2) (unitInterval.le_one p.2)
      exact Prod.ext (Subtype.ext (congrArg Prod.fst h)) (Subtype.ext (congrArg Prod.snd h))
    right_inv := fun p ↦ by
      have h := pushSquareRaw_inv hε0 hε4 (a := b) (b := -1) (p := ((p.1 : ℝ), (p.2 : ℝ)))
        hb1 hb2 (by norm_num) (by norm_num)
        (unitInterval.nonneg p.1) (unitInterval.le_one p.1)
        (unitInterval.nonneg p.2) (unitInterval.le_one p.2)
      exact Prod.ext (Subtype.ext (congrArg Prod.fst h)) (Subtype.ext (congrArg Prod.snd h))
    continuous_toFun := by
      have hraw := continuous_pushSquareRaw_param hε0 hε4
        (a := fun _ : I × I ↦ -1) (b := fun _ : I × I ↦ b) (p := id)
        continuous_const continuous_const continuous_id
        (fun _ ↦ by norm_num) (fun _ ↦ by norm_num) (fun _ ↦ hb1) (fun _ ↦ hb2)
      exact ((continuous_fst.comp hraw).subtype_mk _).prodMk
        ((continuous_snd.comp hraw).subtype_mk _)
    continuous_invFun := by
      have hraw := continuous_pushSquareRaw_param hε0 hε4
        (a := fun _ : I × I ↦ b) (b := fun _ : I × I ↦ -1) (p := id)
        continuous_const continuous_const continuous_id
        (fun _ ↦ hb1) (fun _ ↦ hb2) (fun _ ↦ by norm_num) (fun _ ↦ by norm_num)
      exact ((continuous_fst.comp hraw).subtype_mk _).prodMk
        ((continuous_snd.comp hraw).subtype_mk _) }

private lemma continuous_pushSquare_fwd {α : Type*} [TopologicalSpace α]
    (ε : ℝ) (hε0 : 0 < ε) (hε4 : ε < 1 / 4) {t : α → I} {p : α → I × I}
    (ht : Continuous t) (hp : Continuous p) :
    Continuous (fun x : α ↦ pushSquare ε hε0 hε4 (t x) (p x)) := by
  have hb : Continuous (fun x : α ↦ 3 * (t x : ℝ) - 1) :=
    (continuous_const.mul (continuous_subtypeVal.comp ht)).sub continuous_const
  have hraw := continuous_pushSquareRaw_param hε0 hε4
    (a := fun _ : α ↦ -1) (b := fun x : α ↦ 3 * (t x : ℝ) - 1)
    (p := p) continuous_const hb hp
    (fun _ ↦ by norm_num) (fun _ ↦ by norm_num)
    (fun x ↦ by linarith [unitInterval.nonneg (t x)])
    (fun x ↦ by linarith [unitInterval.le_one (t x)])
  exact ((continuous_fst.comp hraw).subtype_mk _).prodMk
    ((continuous_snd.comp hraw).subtype_mk _)

private lemma continuous_pushSquare_inv {α : Type*} [TopologicalSpace α]
    (ε : ℝ) (hε0 : 0 < ε) (hε4 : ε < 1 / 4) {t : α → I} {p : α → I × I}
    (ht : Continuous t) (hp : Continuous p) :
    Continuous (fun x : α ↦ (pushSquare ε hε0 hε4 (t x)).symm (p x)) := by
  have hb : Continuous (fun x : α ↦ 3 * (t x : ℝ) - 1) :=
    (continuous_const.mul (continuous_subtypeVal.comp ht)).sub continuous_const
  have hraw := continuous_pushSquareRaw_param hε0 hε4
    (a := fun x : α ↦ 3 * (t x : ℝ) - 1) (b := fun _ : α ↦ -1)
    (p := p) hb continuous_const hp
    (fun x ↦ by linarith [unitInterval.nonneg (t x)])
    (fun x ↦ by linarith [unitInterval.le_one (t x)])
    (fun _ ↦ by norm_num) (fun _ ↦ by norm_num)
  exact ((continuous_fst.comp hraw).subtype_mk _).prodMk
    ((continuous_snd.comp hraw).subtype_mk _)

private lemma pushSquare_zero (ε : ℝ) (hε0 : 0 < ε) (hε4 : ε < 1 / 4) (p : I × I) :
    pushSquare ε hε0 hε4 0 p = p := by
  have h := pushSquareRaw_self hε0 (a := -1) (by norm_num) (by norm_num) (p.1, p.2)
  have h0 : 3 * ((0 : I) : ℝ) - 1 = -1 := by norm_num
  apply Prod.ext <;> apply Subtype.ext
  · change (pushSquareRaw ε (-1) (3 * ((0 : I) : ℝ) - 1) (p.1, p.2)).1 = (p.1 : ℝ)
    rw [h0]; exact congrArg Prod.fst h
  · change (pushSquareRaw ε (-1) (3 * ((0 : I) : ℝ) - 1) (p.1, p.2)).2 = (p.2 : ℝ)
    rw [h0]; exact congrArg Prod.snd h

private lemma pushSquare_fst_dist (ε : ℝ) (hε0 : 0 < ε) (hε4 : ε < 1 / 4) (t : I) (p : I × I) :
    |((pushSquare ε hε0 hε4 t p).1 : ℝ) - (p.1 : ℝ)| ≤ 2 * ε :=
  pushSquareRaw_fst_dist hε0 (by norm_num) (by norm_num)
    (by linarith [unitInterval.nonneg t]) (by linarith [unitInterval.le_one t])
    (unitInterval.nonneg p.1) (unitInterval.le_one p.1)
    (unitInterval.nonneg p.2) (unitInterval.le_one p.2)

private lemma pushSquare_fix_mid (ε : ℝ) (hε0 : 0 < ε) (hε4 : ε < 1 / 4) (t : I) {p : I × I}
    (hx1 : 2 * ε ≤ (p.1 : ℝ)) (hx2 : (p.1 : ℝ) ≤ 1 - 2 * ε) :
    pushSquare ε hε0 hε4 t p = p := by
  have h := pushSquareRaw_fix_mid hε0 (a := -1) (b := 3 * (t : ℝ) - 1) (p := ((p.1 : ℝ), (p.2 : ℝ)))
    hx1 hx2 (unitInterval.nonneg p.2) (unitInterval.le_one p.2)
  exact Prod.ext (Subtype.ext (congrArg Prod.fst h)) (Subtype.ext (congrArg Prod.snd h))

private lemma pushSquare_one_edges (ε : ℝ) (hε0 : 0 < ε) (hε4 : ε < 1 / 4) {p : I × I}
    (h : (p.1 : ℝ) = 0 ∨ (p.1 : ℝ) = 1 ∨ (2 * ε ≤ (p.1 : ℝ) ∧ (p.1 : ℝ) ≤ 1 - 2 * ε)) :
    0 < ((pushSquare ε hε0 hε4 1 p).1 : ℝ) ∧ ((pushSquare ε hε0 hε4 1 p).1 : ℝ) < 1 := by
  have h1 : 3 * ((1 : I) : ℝ) - 1 = 2 := by norm_num
  rcases h with h0 | h1' | ⟨hm1, hm2⟩
  · change 0 < (pushSquareRaw ε (-1) (3 * ((1 : I) : ℝ) - 1) (p.1, p.2)).1 ∧
        (pushSquareRaw ε (-1) (3 * ((1 : I) : ℝ) - 1) (p.1, p.2)).1 < 1
    rw [h1, h0]
    exact pushSquareRaw_zero_edge hε0 hε4 (unitInterval.nonneg p.2) (unitInterval.le_one p.2)
  · change 0 < (pushSquareRaw ε (-1) (3 * ((1 : I) : ℝ) - 1) (p.1, p.2)).1 ∧
        (pushSquareRaw ε (-1) (3 * ((1 : I) : ℝ) - 1) (p.1, p.2)).1 < 1
    rw [h1, h1']
    exact pushSquareRaw_one_edge hε0 hε4 (unitInterval.nonneg p.2) (unitInterval.le_one p.2)
  · rw [pushSquare_fix_mid ε hε0 hε4 1 hm1 hm2]
    exact ⟨by linarith, by linarith⟩

end PushSquare

/-! ### Part 2: Infinite-composition isotopy into the pseudo-interior `(0, 1)^ℕ` -/

section PseudoInteriorIsotopy

/-- Coordinatewise lift of `pushSquare` to coordinates `(n, m)` of `ℕ → unitInterval`. -/
private def coordPush (n m : ℕ) (hnm : n ≠ m) (ε : ℝ) (hε0 : 0 < ε) (hε4 : ε < 1 / 4) (t : I) :
    (ℕ → I) ≃ₜ (ℕ → I) :=
  let φ := pushSquare ε hε0 hε4 t
  let fwd : (ℕ → I) → (ℕ → I) := fun z k ↦
    if k = n then (φ (z n, z m)).1
    else if k = m then (φ (z n, z m)).2
    else z k
  let inv : (ℕ → I) → (ℕ → I) := fun z k ↦
    if k = n then (φ.symm (z n, z m)).1
    else if k = m then (φ.symm (z n, z m)).2
    else z k
  { toFun := fwd
    invFun := inv
    left_inv := fun z ↦ funext fun k ↦ by
      have hpair : (fwd z n, fwd z m) = φ (z n, z m) := by
        ext <;> simp [fwd, hnm.symm]
      by_cases hkn : k = n
      · subst hkn; simp only [↓reduceIte, hpair, Homeomorph.symm_apply_apply, inv]
      · by_cases hkm : k = m
        · subst hkm; simp only [hkn, ↓reduceIte, hpair, Homeomorph.symm_apply_apply, inv]
        · simp only [hkn, ↓reduceIte, hkm, inv, fwd]
    right_inv := fun z ↦ funext fun k ↦ by
      have hpair : (inv z n, inv z m) = φ.symm (z n, z m) := by
        ext <;> simp [inv, hnm.symm]
      by_cases hkn : k = n
      · subst hkn; simp only [↓reduceIte, hpair, Homeomorph.apply_symm_apply, fwd]
      · by_cases hkm : k = m
        · subst hkm; simp only [hkn, ↓reduceIte, hpair, Homeomorph.apply_symm_apply, fwd]
        · simp only [hkn, ↓reduceIte, hkm, fwd, inv]
    continuous_toFun := continuous_pi fun k ↦ by
      by_cases hkn : k = n
      · simp only [fwd, ite_eq_left hkn]
        exact continuous_fst.comp (φ.continuous.comp
          ((continuous_apply n).prodMk (continuous_apply m)))
      · by_cases hkm : k = m
        · simp only [fwd, ite_eq_right hkn, ite_eq_left hkm]
          exact continuous_snd.comp (φ.continuous.comp
            ((continuous_apply n).prodMk (continuous_apply m)))
        · simp only [fwd, ite_eq_right hkn, ite_eq_right hkm]
          exact continuous_apply k
    continuous_invFun := continuous_pi fun k ↦ by
      by_cases hkn : k = n
      · simp only [inv, ite_eq_left hkn]
        exact continuous_fst.comp (φ.symm.continuous.comp
          ((continuous_apply n).prodMk (continuous_apply m)))
      · by_cases hkm : k = m
        · simp only [inv, ite_eq_right hkn, ite_eq_left hkm]
          exact continuous_snd.comp (φ.symm.continuous.comp
            ((continuous_apply n).prodMk (continuous_apply m)))
        · simp only [inv, ite_eq_right hkn, ite_eq_right hkm]
          exact continuous_apply k }

private lemma coordPush_apply (n m : ℕ) (hnm : n ≠ m) (ε : ℝ) (hε0 : 0 < ε) (hε4 : ε < 1 / 4)
    (t : I) (z : ℕ → I) (k : ℕ) :
    coordPush n m hnm ε hε0 hε4 t z k =
      if k = n then (pushSquare ε hε0 hε4 t (z n, z m)).1
      else if k = m then (pushSquare ε hε0 hε4 t (z n, z m)).2
      else z k := rfl

private lemma coordPush_symm_apply (n m : ℕ) (hnm : n ≠ m) (ε : ℝ) (hε0 : 0 < ε) (hε4 : ε < 1 / 4)
    (t : I) (z : ℕ → I) (k : ℕ) :
    (coordPush n m hnm ε hε0 hε4 t).symm z k =
      if k = n then ((pushSquare ε hε0 hε4 t).symm (z n, z m)).1
      else if k = m then ((pushSquare ε hε0 hε4 t).symm (z n, z m)).2
      else z k := rfl

private lemma continuous_coordPush_fwd {α : Type*} [TopologicalSpace α]
    (n m : ℕ) (hnm : n ≠ m) (ε : ℝ) (hε0 : 0 < ε) (hε4 : ε < 1 / 4)
    {t : α → I} {z : α → ℕ → I} (ht : Continuous t) (hz : Continuous z) :
    Continuous (fun a : α ↦ coordPush n m hnm ε hε0 hε4 (t a) (z a)) := by
  refine continuous_pi fun k ↦ ?_
  have hpair : Continuous (fun a : α ↦ pushSquare ε hε0 hε4 (t a) (z a n, z a m)) :=
    continuous_pushSquare_fwd ε hε0 hε4 ht
      (((continuous_apply n).comp hz).prodMk ((continuous_apply m).comp hz))
  by_cases hkn : k = n
  · exact (continuous_fst.comp hpair).congr fun a ↦ by rw [coordPush_apply, ite_eq_left hkn]; rfl
  · by_cases hkm : k = m
    · exact (continuous_snd.comp hpair).congr fun a ↦ by
        rw [coordPush_apply, ite_eq_right hkn, ite_eq_left hkm]; rfl
    · exact ((continuous_apply k).comp hz).congr fun a ↦ by
        rw [coordPush_apply, ite_eq_right hkn, ite_eq_right hkm]; rfl

private lemma continuous_coordPush_inv {α : Type*} [TopologicalSpace α]
    (n m : ℕ) (hnm : n ≠ m) (ε : ℝ) (hε0 : 0 < ε) (hε4 : ε < 1 / 4)
    {t : α → I} {z : α → ℕ → I} (ht : Continuous t) (hz : Continuous z) :
    Continuous (fun a : α ↦ (coordPush n m hnm ε hε0 hε4 (t a)).symm (z a)) := by
  refine continuous_pi fun k ↦ ?_
  have hpair : Continuous (fun a : α ↦ (pushSquare ε hε0 hε4 (t a)).symm (z a n, z a m)) :=
    continuous_pushSquare_inv ε hε0 hε4 ht
      (((continuous_apply n).comp hz).prodMk ((continuous_apply m).comp hz))
  by_cases hkn : k = n
  · exact (continuous_fst.comp hpair).congr fun a ↦ by
      rw [coordPush_symm_apply, ite_eq_left hkn]; rfl
  · by_cases hkm : k = m
    · exact (continuous_snd.comp hpair).congr fun a ↦ by
        rw [coordPush_symm_apply, ite_eq_right hkn, ite_eq_left hkm]; rfl
    · exact ((continuous_apply k).comp hz).congr fun a ↦ by
        rw [coordPush_symm_apply, ite_eq_right hkn, ite_eq_right hkm]; rfl

/-- By compactness of `Q × Q` (Cantor's intersection theorem), any metric threshold `δ > 0` on a
compact metric copy `Q ≃ₜ (ℕ → unitInterval)` is controlled by a finite prefix of coordinates. -/
private lemma exists_coord_bound_of_pos {Q : Type} [MetricSpace Q] [CompactSpace Q]
    (e : Q ≃ₜ (ℕ → I)) {δ : ℝ} (hδ : 0 < δ) :
    ∃ M : ℕ, ∀ z w : Q,
      (∀ i < M, |(e z i : ℝ) - (e w i : ℝ)| ≤ 1 / (M + 1 : ℝ)) → dist z w < δ := by
  let K : ℕ → Set (Q × Q) := fun k ↦
    {p | δ ≤ dist p.1 p.2 ∧ ∀ i < k, |(e p.1 i : ℝ) - (e p.2 i : ℝ)| ≤ 1 / (k + 1 : ℝ)}
  have hK_closed : ∀ k, IsClosed (K k) := fun k ↦ by
    have h1 : IsClosed {p : Q × Q | δ ≤ dist p.1 p.2} :=
      isClosed_le continuous_const (continuous_fst.dist continuous_snd)
    have h2 : IsClosed {p : Q × Q |
        ∀ i < k, |(e p.1 i : ℝ) - (e p.2 i : ℝ)| ≤ 1 / (k + 1 : ℝ)} := by
      have heq : {p : Q × Q |
          ∀ i < k, |(e p.1 i : ℝ) - (e p.2 i : ℝ)| ≤ 1 / (k + 1 : ℝ)} =
          ⋂ i : Fin k, {p : Q × Q |
            |(e p.1 i.val : ℝ) - (e p.2 i.val : ℝ)| ≤ 1 / (k + 1 : ℝ)} := by
        ext p
        simp only [mem_ofPred_eq, mem_iInter]
        exact ⟨fun h i ↦ h i.val i.isLt, fun h i hi ↦ h ⟨i, hi⟩⟩
      rw [heq]
      refine isClosed_iInter fun i ↦ isClosed_le ?_ continuous_const
      exact ((continuous_subtypeVal.comp
        ((continuous_apply i.val).comp (e.continuous.comp continuous_fst))).sub
        (continuous_subtypeVal.comp
          ((continuous_apply i.val).comp (e.continuous.comp continuous_snd)))).abs
    exact h1.inter h2
  have hK_anti : ∀ k, K (k + 1) ⊆ K k := fun k p hp ↦ by
    refine ⟨hp.1, fun i hi ↦ (hp.2 i (Nat.lt_succ_of_lt hi)).trans ?_⟩
    exact one_div_le_one_div_of_le (by positivity) (by push_cast; linarith)
  have hK_empty : (⋂ k, K k) = ∅ := by
    ext ⟨z, w⟩
    simp only [mem_iInter, mem_empty_iff_false, iff_false]
    intro hmem
    have hzw : z = w := e.injective <| funext fun i ↦ Subtype.ext <| by
      have hle0 : |(e z i : ℝ) - (e w i : ℝ)| ≤ 0 := by
        by_contra hpos
        push Not at hpos
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
        let m := max k (i + 1)
        have h1 : |(e z i : ℝ) - (e w i : ℝ)| ≤ 1 / (m + 1 : ℝ) :=
          (hmem m).2 i (lt_of_lt_of_le (Nat.lt_succ_self i) (le_max_right _ _))
        have hle_m : (k + 1 : ℝ) ≤ (m + 1 : ℝ) := by
          exact_mod_cast Nat.add_le_add_right (le_max_left k (i + 1)) 1
        have h2 : 1 / (m + 1 : ℝ) ≤ 1 / (k + 1 : ℝ) :=
          one_div_le_one_div_of_le (by positivity) hle_m
        linarith
      exact sub_eq_zero.1 (abs_eq_zero.1 (le_antisymm hle0 (abs_nonneg _)))
    have hdist : δ ≤ dist z w := (hmem 0).1
    rw [hzw, dist_self] at hdist
    linarith
  by_contra hall
  push Not at hall
  have hne : ∀ k, (K k).Nonempty := fun k ↦ by
    obtain ⟨z, w, hzw, hge⟩ := hall k
    exact ⟨(z, w), hge, hzw⟩
  have hinter := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    K hK_anti hne (hK_closed 0).isCompact hK_closed
  rw [hK_empty] at hinter
  exact hinter.ne_empty rfl

/-- Geometric-series bound for a sequence of maps with consecutive increments `≤ (1 / 2) ^ n`. -/
private lemma dist_le_two_mul_half_pow' {α X : Type*} [MetricSpace X]
    {f : ℕ → α → X} (hstep : ∀ n a, dist (f (n + 1) a) (f n a) ≤ (1 / 2 : ℝ) ^ n) :
    ∀ m d a, dist (f m a) (f (m + d) a) ≤ 2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ d) := by
  intro m d
  induction d with
  | zero => intro a; simp only [add_zero, dist_self, one_div, inv_pow, pow_zero, sub_self,
      mul_zero, Std.le_refl]
  | succ d ih =>
    intro a
    have h1 := ih a
    have h2 : dist (f (m + d) a) (f (m + d + 1) a) ≤ (1 / 2 : ℝ) ^ (m + d) := by
      rw [dist_comm]; exact hstep (m + d) a
    calc dist (f m a) (f (m + (d + 1)) a)
        ≤ dist (f m a) (f (m + d) a) + dist (f (m + d) a) (f (m + d + 1) a) := dist_triangle _ _ _
      _ ≤ 2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ d) + (1 / 2 : ℝ) ^ (m + d) := add_le_add h1 h2
      _ = 2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ (d + 1)) := by rw [pow_add, pow_succ]; ring

/-- Uniform convergence of continuous maps `α → X` with `(1 / 2) ^ n` increments into a complete
metric space `X`. -/
private lemma exists_uniform_limit_of_half_pow' {α X : Type*} [TopologicalSpace α]
    [MetricSpace X] [CompleteSpace X]
    {f : ℕ → α → X} (hcont : ∀ n, Continuous (f n))
    (hstep : ∀ n a, dist (f (n + 1) a) (f n a) ≤ (1 / 2 : ℝ) ^ n) :
    ∃ g : α → X, Continuous g ∧
      (∀ a, Tendsto (fun n ↦ f n a) atTop (𝓝 (g a))) ∧
      (∀ m a, dist (f m a) (g a) ≤ 2 * (1 / 2 : ℝ) ^ m) := by
  have hbound : ∀ m n a, m ≤ n → dist (f m a) (f n a) ≤ 2 * (1 / 2 : ℝ) ^ m := by
    intro m n a hmn
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hmn
    have h := dist_le_two_mul_half_pow' hstep m d a
    have hpos : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ d := by positivity
    have hmpos : (0 : ℝ) ≤ 2 * (1 / 2 : ℝ) ^ m := by positivity
    nlinarith
  have hcauchy : ∀ a : α, CauchySeq (fun n ↦ f n a) := by
    intro a
    rw [Metric.cauchySeq_iff]
    intro ε hε
    have htend : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
        (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
    obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.1 htend) (ε / 2) (half_pos hε)
    refine ⟨N, fun m hm n hn ↦ ?_⟩
    have hNlt : 2 * (1 / 2 : ℝ) ^ N < ε / 2 := by
      have := hN N le_rfl
      rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
      exact this
    have h1 : dist (f N a) (f m a) ≤ 2 * (1 / 2 : ℝ) ^ N := hbound N m a hm
    have h2 : dist (f N a) (f n a) ≤ 2 * (1 / 2 : ℝ) ^ N := hbound N n a hn
    calc dist (f m a) (f n a) ≤ dist (f m a) (f N a) + dist (f N a) (f n a) := dist_triangle _ _ _
      _ = dist (f N a) (f m a) + dist (f N a) (f n a) := by rw [dist_comm (f m a)]
      _ < ε / 2 + ε / 2 := by linarith
      _ = ε := add_halves ε
  choose g hg using fun a ↦ cauchySeq_tendsto_of_complete (hcauchy a)
  have hlim_bound : ∀ m a, dist (f m a) (g a) ≤ 2 * (1 / 2 : ℝ) ^ m := by
    intro m a
    have htend : Tendsto (fun n ↦ dist (f m a) (f n a)) atTop (𝓝 (dist (f m a) (g a))) :=
      tendsto_const_nhds.dist (hg a)
    exact le_of_tendsto htend (Filter.eventually_atTop.2 ⟨m, fun n hn ↦ hbound m n a hn⟩)
  have hg_cont : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro a₀
    rw [Metric.continuousAt_iff']
    intro ε hε
    have htend : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
        (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
    obtain ⟨m, hm⟩ := (Metric.tendsto_atTop.1 htend) (ε / 3) (by linarith)
    have hmlt : 2 * (1 / 2 : ℝ) ^ m < ε / 3 := by
      have := hm m le_rfl
      rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
      exact this
    have hnhd : ∀ᶠ a in 𝓝 a₀, dist (f m a) (f m a₀) < ε / 3 :=
      (Metric.continuousAt_iff'.1 (hcont m).continuousAt) (ε / 3) (by linarith)
    filter_upwards [hnhd] with a ha
    have h1 : dist (g a) (f m a) ≤ 2 * (1 / 2 : ℝ) ^ m := by rw [dist_comm]; exact hlim_bound m a
    have h3 : dist (f m a₀) (g a₀) ≤ 2 * (1 / 2 : ℝ) ^ m := hlim_bound m a₀
    calc dist (g a) (g a₀) ≤ dist (g a) (f m a) + dist (f m a) (g a₀) := dist_triangle _ _ _
      _ ≤ dist (g a) (f m a) + (dist (f m a) (f m a₀) + dist (f m a₀) (g a₀)) :=
          add_le_add le_rfl (dist_triangle _ _ _)
      _ < ε := by linarith
  exact ⟨g, hg_cont, hg, hlim_bound⟩

/-- State carried through the inductive boundary-pushing isotopy construction. -/
private structure IsotopyState (Q : Type) [TopologicalSpace Q] where
  fwd : I × Q → Q
  inv : I × Q → Q
  hcont_fwd : Continuous fwd
  hcont_inv : Continuous inv
  hleft : ∀ t x, inv (t, fwd (t, x)) = x
  hright : ∀ t y, fwd (t, inv (t, y)) = y
  hzero : ∀ x, fwd (0, x) = x

private def marginPos (x : ℝ) : ℝ :=
  if 0 < x ∧ x < 1 then min x (1 - x) / 2 else 1 / 8

private lemma marginPos_pos (x : ℝ) : 0 < marginPos x := by
  unfold marginPos
  split_ifs with h
  · exact half_pos (lt_min h.1 (by linarith [h.2]))
  · norm_num

/-- One inductive step: push coordinate `n` of `e (s.fwd (1, p))` and `e (s.fwd (1, q))` strictly
into `(0, 1)` while fixing all coordinates `< n` and keeping both forward and inverse increments
bounded by `(1 / 2) ^ n`. -/
private lemma isotopy_step {Q : Type} [MetricSpace Q] [CompactSpace Q] (e : Q ≃ₜ (ℕ → I))
    (p q : Q) (n : ℕ) (s : IsotopyState Q) :
    ∃ s' : IsotopyState Q,
      (∀ t x, dist (s'.fwd (t, x)) (s.fwd (t, x)) ≤ (1 / 2 : ℝ) ^ n) ∧
      (∀ t y, dist (s'.inv (t, y)) (s.inv (t, y)) ≤ (1 / 2 : ℝ) ^ n) ∧
      (∀ k < n, ∀ t x, e (s'.fwd (t, x)) k = e (s.fwd (t, x)) k) ∧
      (0 < (e (s'.fwd (1, p)) n : ℝ) ∧ (e (s'.fwd (1, p)) n : ℝ) < 1) ∧
      (0 < (e (s'.fwd (1, q)) n : ℝ) ∧ (e (s'.fwd (1, q)) n : ℝ) < 1) := by
  have hhalf_pos : (0 : ℝ) < (1 / 2 : ℝ) ^ n := by positivity
  have hunif : UniformContinuous s.inv := CompactSpace.uniformContinuous_of_continuous s.hcont_inv
  obtain ⟨δ₁, hδ₁_pos, hδ₁⟩ := Metric.uniformContinuous_iff.1 hunif ((1 / 2 : ℝ) ^ n) hhalf_pos
  let δ : ℝ := min δ₁ ((1 / 2 : ℝ) ^ n)
  have hδ_pos : 0 < δ := lt_min hδ₁_pos hhalf_pos
  obtain ⟨M, hM⟩ := exists_coord_bound_of_pos e hδ_pos
  let m : ℕ := max (n + 1) M
  have hnm : n ≠ m := by
    have : n < m := lt_of_lt_of_le (Nat.lt_succ_self n) (le_max_left _ _)
    exact this.ne
  let a : ℝ := (e (s.fwd (1, p)) n : ℝ)
  let b : ℝ := (e (s.fwd (1, q)) n : ℝ)
  let ε : ℝ := min (1 / 8) (min (1 / (2 * (M + 1 : ℝ))) (min (marginPos a) (marginPos b)))
  have hε0 : 0 < ε := lt_min (by norm_num) (lt_min (by positivity)
    (lt_min (marginPos_pos a) (marginPos_pos b)))
  have hε4 : ε < 1 / 4 := lt_of_le_of_lt (min_le_left _ _) (by norm_num)
  have h2ε_M : 2 * ε ≤ 1 / (M + 1 : ℝ) := by
    have hle : ε ≤ 1 / (2 * (M + 1 : ℝ)) := (min_le_right _ _).trans (min_le_left _ _)
    have hpos : (0 : ℝ) < M + 1 := by positivity
    calc 2 * ε ≤ 2 * (1 / (2 * (M + 1 : ℝ))) := by linarith
      _ = 1 / (M + 1 : ℝ) := by field_simp [hpos.ne']
  let φ : I → (Q ≃ₜ Q) := fun t ↦ e.trans ((coordPush n m hnm ε hε0 hε4 t).trans e.symm)
  have he_φ : ∀ t z, e (φ t z) = coordPush n m hnm ε hε0 hε4 t (e z) := fun t z ↦ by
    simp only [Homeomorph.trans_apply, Homeomorph.apply_symm_apply, φ]
  have hφ_disp : ∀ t z, dist (φ t z) z < δ := by
    intro t z
    refine hM (φ t z) z fun i hiM ↦ ?_
    rw [he_φ, coordPush_apply]
    by_cases hin : i = n
    · subst hin
      rw [ite_eq_left rfl]
      exact (pushSquare_fst_dist ε hε0 hε4 t (e z i, e z m)).trans h2ε_M
    · have him : i ≠ m := (lt_of_lt_of_le hiM (le_max_right _ _)).ne
      rw [ite_eq_right hin, ite_eq_right him, sub_self, abs_zero]
      positivity
  let s' : IsotopyState Q :=
    { fwd := fun u ↦ φ u.1 (s.fwd u)
      inv := fun u ↦ s.inv (u.1, (φ u.1).symm u.2)
      hcont_fwd := e.symm.continuous.comp
        (continuous_coordPush_fwd n m hnm ε hε0 hε4 continuous_fst (e.continuous.comp s.hcont_fwd))
      hcont_inv := by
        have h2 : Continuous (fun u : I × Q ↦ (φ u.1).symm u.2) :=
          e.symm.continuous.comp
            (continuous_coordPush_inv n m hnm ε hε0 hε4 continuous_fst
              (e.continuous.comp continuous_snd))
        exact s.hcont_inv.comp (continuous_fst.prodMk h2)
      hleft := fun t x ↦ by simp only [Homeomorph.symm_apply_apply, s.hleft]
      hright := fun t y ↦ by simp only [s.hright, Homeomorph.apply_symm_apply]
      hzero := fun x ↦ by
        have hs0 : s.fwd (0, x) = x := s.hzero x
        change φ 0 (s.fwd (0, x)) = x
        rw [hs0]
        apply e.injective
        rw [he_φ]
        funext k
        rw [coordPush_apply, pushSquare_zero]
        split_ifs with h1 h2
        · subst h1; rfl
        · subst h2; rfl
        · rfl }
  have hpush_coord : ∀ x : Q,
      (ε ≤ marginPos (e (s.fwd (1, x)) n : ℝ)) →
      0 < (e (s'.fwd (1, x)) n : ℝ) ∧ (e (s'.fwd (1, x)) n : ℝ) < 1 := by
    intro x hεx
    have hcoord : e (s'.fwd (1, x)) n =
        (pushSquare ε hε0 hε4 1 (e (s.fwd (1, x)) n, e (s.fwd (1, x)) m)).1 := by
      change e (φ 1 (s.fwd (1, x))) n = _
      rw [he_φ, coordPush_apply, ite_eq_left rfl]
    rw [hcoord]
    refine pushSquare_one_edges ε hε0 hε4 ?_
    set v : ℝ := (e (s.fwd (1, x)) n : ℝ)
    have hv0 : 0 ≤ v := unitInterval.nonneg _
    have hv1 : v ≤ 1 := unitInterval.le_one _
    rcases hv0.eq_or_lt with h0 | h0
    · exact Or.inl h0.symm
    · rcases hv1.eq_or_lt with h1 | h1
      · exact Or.inr (Or.inl h1)
      · right; right
        have hm : marginPos v = min v (1 - v) / 2 := by simp only [marginPos, h0, h1, and_self,
            ↓reduceIte]
        rw [hm] at hεx
        exact ⟨by linarith [min_le_left v (1 - v)], by linarith [min_le_right v (1 - v)]⟩
  refine ⟨s', ?_, ?_, ?_, ?_, ?_⟩
  · intro t x
    exact ((hφ_disp t (s.fwd (t, x))).trans_le (min_le_right _ _)).le
  · intro t y
    have hdisp_inv : dist ((φ t).symm y) y < δ₁ := by
      have h1 := hφ_disp t ((φ t).symm y)
      rw [Homeomorph.apply_symm_apply, dist_comm] at h1
      exact lt_of_lt_of_le h1 (min_le_left _ _)
    have hprod : dist (t, (φ t).symm y) (t, y) < δ₁ := by
      rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg]
      exact hdisp_inv
    exact (hδ₁ hprod).le
  · intro k hk t x
    have hkn : k ≠ n := hk.ne
    have hkm : k ≠ m := (lt_trans hk (lt_of_lt_of_le (Nat.lt_succ_self n) (le_max_left _ _))).ne
    change e (φ t (s.fwd (t, x))) k = e (s.fwd (t, x)) k
    rw [he_φ, coordPush_apply, ite_eq_right hkn, ite_eq_right hkm]
  · exact hpush_coord p ((min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _)))
  · exact hpush_coord q ((min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _)))

/-- Metric-space version of `exists_isotopy_to_pseudoInterior`, polymorphic over any compact metric
copy `Q ≃ₜ (ℕ → unitInterval)`. -/
private theorem exists_isotopy_to_pseudoInterior_metric {Q : Type} [MetricSpace Q] [CompactSpace Q]
    (e : Q ≃ₜ (ℕ → I)) (p q : ℕ → I) :
    ∃ (F G : unitInterval × (ℕ → unitInterval) → (ℕ → unitInterval)),
      Continuous F ∧ Continuous G ∧
      (∀ t x, G (t, F (t, x)) = x) ∧
      (∀ t y, F (t, G (t, y)) = y) ∧
      (∀ x, F (0, x) = x) ∧
      (∀ n, 0 < (F (1, p) n : ℝ) ∧ (F (1, p) n : ℝ) < 1) ∧
      (∀ n, 0 < (F (1, q) n : ℝ) ∧ (F (1, q) n : ℝ) < 1) := by
  let pQ : Q := e.symm p
  let qQ : Q := e.symm q
  let s0 : IsotopyState Q :=
    { fwd := Prod.snd
      inv := Prod.snd
      hcont_fwd := continuous_snd
      hcont_inv := continuous_snd
      hleft := fun _ _ ↦ rfl
      hright := fun _ _ ↦ rfl
      hzero := fun _ ↦ rfl }
  let seq : ℕ → IsotopyState Q :=
    Nat.rec s0 fun n s ↦ (isotopy_step e pQ qQ n s).choose
  have hspec : ∀ n,
      (∀ t x, dist ((seq (n + 1)).fwd (t, x)) ((seq n).fwd (t, x)) ≤ (1 / 2 : ℝ) ^ n) ∧
      (∀ t y, dist ((seq (n + 1)).inv (t, y)) ((seq n).inv (t, y)) ≤ (1 / 2 : ℝ) ^ n) ∧
      (∀ k < n, ∀ t x, e ((seq (n + 1)).fwd (t, x)) k = e ((seq n).fwd (t, x)) k) ∧
      (0 < (e ((seq (n + 1)).fwd (1, pQ)) n : ℝ) ∧ (e ((seq (n + 1)).fwd (1, pQ)) n : ℝ) < 1) ∧
      (0 < (e ((seq (n + 1)).fwd (1, qQ)) n : ℝ) ∧ (e ((seq (n + 1)).fwd (1, qQ)) n : ℝ) < 1) :=
    fun n ↦ (isotopy_step e pQ qQ n (seq n)).choose_spec
  obtain ⟨FQ, hFQ_cont, hFQ_tend, hFQ_unif⟩ :=
    exists_uniform_limit_of_half_pow' (f := fun n ↦ (seq n).fwd) (fun n ↦ (seq n).hcont_fwd)
      (fun n u ↦ (hspec n).1 u.1 u.2)
  obtain ⟨GQ, hGQ_cont, hGQ_tend, hGQ_unif⟩ :=
    exists_uniform_limit_of_half_pow' (f := fun n ↦ (seq n).inv) (fun n ↦ (seq n).hcont_inv)
      (fun n u ↦ (hspec n).2.1 u.1 u.2)
  have hleftQ : ∀ t x, GQ (t, FQ (t, x)) = x := by
    intro t x
    refine eq_of_forall_dist_le fun ε hε ↦ ?_
    have htend : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
        (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
    obtain ⟨N₁, hN₁⟩ := (Metric.tendsto_atTop.1 htend) (ε / 2) (half_pos hε)
    have hGcomp : Tendsto (fun n ↦ GQ (t, (seq n).fwd (t, x))) atTop (𝓝 (GQ (t, FQ (t, x)))) :=
      hGQ_cont.continuousAt.tendsto.comp (tendsto_const_nhds.prodMk_nhds (hFQ_tend (t, x)))
    obtain ⟨N₂, hN₂⟩ := (Metric.tendsto_atTop.1 hGcomp) (ε / 2) (half_pos hε)
    let N := max N₁ N₂
    have h1 : dist (GQ (t, FQ (t, x))) (GQ (t, (seq N).fwd (t, x))) < ε / 2 := by
      rw [dist_comm]; exact hN₂ N (le_max_right _ _)
    have h2 : dist (GQ (t, (seq N).fwd (t, x))) x ≤ 2 * (1 / 2 : ℝ) ^ N := by
      have := hGQ_unif N (t, (seq N).fwd (t, x))
      rw [(seq N).hleft, dist_comm] at this
      exact this
    have h3 : 2 * (1 / 2 : ℝ) ^ N < ε / 2 := by
      have := hN₁ N (le_max_left _ _)
      rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
      exact this
    exact (dist_triangle _ (GQ (t, (seq N).fwd (t, x))) _).trans (by linarith)
  have hrightQ : ∀ t y, FQ (t, GQ (t, y)) = y := by
    intro t y
    refine eq_of_forall_dist_le fun ε hε ↦ ?_
    have htend : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
        (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
    obtain ⟨N₁, hN₁⟩ := (Metric.tendsto_atTop.1 htend) (ε / 2) (half_pos hε)
    have hFcomp : Tendsto (fun n ↦ FQ (t, (seq n).inv (t, y))) atTop (𝓝 (FQ (t, GQ (t, y)))) :=
      hFQ_cont.continuousAt.tendsto.comp (tendsto_const_nhds.prodMk_nhds (hGQ_tend (t, y)))
    obtain ⟨N₂, hN₂⟩ := (Metric.tendsto_atTop.1 hFcomp) (ε / 2) (half_pos hε)
    let N := max N₁ N₂
    have h1 : dist (FQ (t, GQ (t, y))) (FQ (t, (seq N).inv (t, y))) < ε / 2 := by
      rw [dist_comm]; exact hN₂ N (le_max_right _ _)
    have h2 : dist (FQ (t, (seq N).inv (t, y))) y ≤ 2 * (1 / 2 : ℝ) ^ N := by
      have := hFQ_unif N (t, (seq N).inv (t, y))
      rw [(seq N).hright, dist_comm] at this
      exact this
    have h3 : 2 * (1 / 2 : ℝ) ^ N < ε / 2 := by
      have := hN₁ N (le_max_left _ _)
      rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
      exact this
    exact (dist_triangle _ (FQ (t, (seq N).inv (t, y))) _).trans (by linarith)
  have hzeroQ : ∀ x, FQ (0, x) = x := fun x ↦ by
    refine tendsto_nhds_unique (hFQ_tend (0, x)) ?_
    exact tendsto_const_nhds.congr fun n ↦ ((seq n).hzero x).symm
  have hstab : ∀ n d x, e ((seq (n + 1 + d)).fwd (1, x)) n = e ((seq (n + 1)).fwd (1, x)) n := by
    intro n d x
    induction d with
    | zero => rfl
    | succ d ih =>
      have hstep := (hspec (n + 1 + d)).2.2.1 n (by omega) 1 x
      exact hstep.trans ih
  have hlim_coord : ∀ n x, e (FQ (1, x)) n = e ((seq (n + 1)).fwd (1, x)) n := by
    intro n x
    have htend : Tendsto (fun k ↦ e ((seq k).fwd (1, x)) n) atTop (𝓝 (e (FQ (1, x)) n)) :=
      ((continuous_apply n).comp e.continuous).continuousAt.tendsto.comp (hFQ_tend (1, x))
    refine tendsto_nhds_unique htend ?_
    refine tendsto_const_nhds.congr' (Filter.eventually_atTop.2 ⟨n + 1, fun m hm ↦ ?_⟩)
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hm
    exact (hstab n d x).symm
  let F : I × (ℕ → I) → (ℕ → I) := fun u ↦ e (FQ (u.1, e.symm u.2))
  let G : I × (ℕ → I) → (ℕ → I) := fun u ↦ e (GQ (u.1, e.symm u.2))
  refine ⟨F, G,
    e.continuous.comp
      (hFQ_cont.comp (continuous_fst.prodMk (e.symm.continuous.comp continuous_snd))),
    e.continuous.comp
      (hGQ_cont.comp (continuous_fst.prodMk (e.symm.continuous.comp continuous_snd))),
    fun t x ↦ by simp only [Homeomorph.symm_apply_apply, hleftQ, Homeomorph.apply_symm_apply, G, F],
    fun t y ↦ by simp [F, G, hrightQ],
    fun x ↦ by simp only [hzeroQ, Homeomorph.apply_symm_apply, F],
    fun n ↦ by
      change 0 < (e (FQ (1, pQ)) n : ℝ) ∧ (e (FQ (1, pQ)) n : ℝ) < 1
      rw [hlim_coord n pQ]; exact (hspec n).2.2.2.1,
    fun n ↦ by
      change 0 < (e (FQ (1, qQ)) n : ℝ) ∧ (e (FQ (1, qQ)) n : ℝ) < 1
      rw [hlim_coord n qQ]; exact (hspec n).2.2.2.2⟩

/-- Thin wrapper around `ℕ → unitInterval` with only the product topology (no `Pi.uniformSpace`),
so `metrizableSpaceMetric` attaches a compatible metric without typeclass diamonds. -/
private structure QWrap where
  val : ℕ → unitInterval

private instance : TopologicalSpace QWrap := TopologicalSpace.induced QWrap.val inferInstance

private def qWrapHomeomorph : QWrap ≃ₜ (ℕ → unitInterval) :=
  { toFun := QWrap.val
    invFun := QWrap.mk
    left_inv := fun ⟨_⟩ ↦ rfl
    right_inv := fun _ ↦ rfl
    continuous_toFun := continuous_induced_dom
    continuous_invFun := continuous_induced_rng.2 continuous_id }

private instance : CompactSpace QWrap := qWrapHomeomorph.symm.compactSpace

private instance : T2Space QWrap := qWrapHomeomorph.isEmbedding.t2Space

private instance : SecondCountableTopology QWrap :=
  qWrapHomeomorph.isInducing.secondCountableTopology

private instance : RegularSpace QWrap := qWrapHomeomorph.isInducing.regularSpace

private instance : MetrizableSpace QWrap := metrizableSpace_of_t3_secondCountable QWrap

/-- **Boundary-pushing isotopy on the Hilbert cube**: for any two points `p, q : ℕ → unitInterval`,
there exists a continuous ambient isotopy `F` (with continuous inverse `G`) starting at the
identity at `t = 0` whose time-`1` homeomorphism maps both `p` and `q` into the pseudo-interior
`(0, 1)^ℕ`. -/
theorem exists_isotopy_to_pseudoInterior (p q : ℕ → unitInterval) :
    ∃ (F G : unitInterval × (ℕ → unitInterval) → (ℕ → unitInterval)),
      Continuous F ∧ Continuous G ∧
      (∀ t x, G (t, F (t, x)) = x) ∧
      (∀ t y, F (t, G (t, y)) = y) ∧
      (∀ x, F (0, x) = x) ∧
      (∀ n, 0 < (F (1, p) n : ℝ) ∧ (F (1, p) n : ℝ) < 1) ∧
      (∀ n, 0 < (F (1, q) n : ℝ) ∧ (F (1, q) n : ℝ) < 1) := by
  let _ : MetricSpace QWrap := TopologicalSpace.metrizableSpaceMetric QWrap
  exact exists_isotopy_to_pseudoInterior_metric qWrapHomeomorph p q

end PseudoInteriorIsotopy

/-! ### Part 3: Bihomogeneity and homogeneity (Keller's theorem) -/

section Homogeneity

/-- Orientation-reversing three-piece linear involution on `[0, 1]` sending `0 ↦ 1`, `a ↦ b`,
`b ↦ a`, `1 ↦ 0` for `0 < a < b < 1`. -/
private def swapRaw (a b x : ℝ) : ℝ :=
  if x ≤ a then 1 - x * (1 - b) / a
  else if x ≤ b then a + b - x
  else (1 - x) * a / (1 - b)

private lemma swapRaw_mem_unit {a b x : ℝ} (ha0 : 0 < a) (hab : a < b) (hb1 : b < 1)
    (hx0 : 0 ≤ x) (hx1 : x ≤ 1) : 0 ≤ swapRaw a b x ∧ swapRaw a b x ≤ 1 := by
  have h1b : 0 < 1 - b := by linarith
  unfold swapRaw
  split_ifs with h1 h2
  · constructor
    · have hdiv : x * (1 - b) / a ≤ 1 - b := by
        rw [div_le_iff₀ ha0]; nlinarith
      linarith
    · have : 0 ≤ x * (1 - b) / a := div_nonneg (mul_nonneg hx0 h1b.le) ha0.le
      linarith
  · exact ⟨by linarith, by linarith⟩
  · constructor
    · exact div_nonneg (mul_nonneg (by linarith) ha0.le) h1b.le
    · have hdiv : (1 - x) * a / (1 - b) ≤ a := by
        rw [div_le_iff₀ h1b]; nlinarith
      linarith

private lemma swapRaw_invol {a b x : ℝ} (ha0 : 0 < a) (hab : a < b) (hb1 : b < 1) :
    swapRaw a b (swapRaw a b x) = x := by
  have h1b : 0 < 1 - b := by linarith
  by_cases h1 : x ≤ a
  · by_cases hxa : x = a
    · rw [hxa]
      have h1' : swapRaw a b a = b := by
        simp only [swapRaw, le_refl, ↓reduceIte]
        field_simp [ha0.ne']; ring
      have h2' : swapRaw a b b = a := by
        simp only [swapRaw, not_le.2 hab, le_refl, ↓reduceIte]
        ring
      rw [h1', h2']
    · have hxlt : x < a := lt_of_le_of_ne h1 hxa
      have hy_gt : b < 1 - x * (1 - b) / a := by
        have hdiv : x * (1 - b) / a < 1 - b := by
          rw [div_lt_iff₀ ha0]; nlinarith
        linarith
      have hy_gta : a < 1 - x * (1 - b) / a := lt_trans hab hy_gt
      simp only [swapRaw, h1, ↓reduceIte, not_le.2 hy_gta, not_le.2 hy_gt]
      field_simp [ha0.ne', h1b.ne']; ring
  · push Not at h1
    by_cases h2 : x ≤ b
    · have hy_le : a + b - x ≤ b := by linarith
      by_cases hxb : x = b
      · rw [hxb]
        have h1' : swapRaw a b b = a := by
          simp only [swapRaw, not_le.2 hab, le_refl, ↓reduceIte]; ring
        have h2' : swapRaw a b a = b := by
          simp only [swapRaw, le_refl, ↓reduceIte]; field_simp [ha0.ne']; ring
        rw [h1', h2']
      · have hy_gta : a < a + b - x := by linarith [lt_of_le_of_ne h2 hxb]
        simp only [swapRaw, not_le.2 h1, h2, ↓reduceIte, not_le.2 hy_gta, hy_le]
        ring
    · push Not at h2
      have hy_lt : (1 - x) * a / (1 - b) < a := by
        rw [div_lt_iff₀ h1b]; nlinarith
      simp only [swapRaw, not_le.2 h1, not_le.2 h2, ↓reduceIte, hy_lt.le]
      field_simp [ha0.ne', h1b.ne']; ring

/-- Continuity of `swapRaw a b` for `0 < a < b < 1`. -/
private lemma continuous_swapRaw' {a b : ℝ} (ha0 : 0 < a) (hab : a < b) (hb1 : b < 1) :
    Continuous (swapRaw a b) := by
  have h1 : Continuous (fun x : ℝ ↦ 1 - x * (1 - b) / a) :=
    continuous_const.sub ((continuous_id.mul continuous_const).div_const a)
  have h2 : Continuous (fun x : ℝ ↦ a + b - x) := continuous_const.sub continuous_id
  have h3 : Continuous (fun x : ℝ ↦ (1 - x) * a / (1 - b)) :=
    ((continuous_const.sub continuous_id).mul continuous_const).div_const (1 - b)
  have h23 : Continuous (fun x : ℝ ↦ if x ≤ b then a + b - x else (1 - x) * a / (1 - b)) :=
    Continuous.if_le h2 h3 continuous_id continuous_const fun x hx ↦ by
      rw [hx]; field_simp [(by linarith : 1 - b ≠ 0)]; ring
  refine Continuous.if_le h1 h23 continuous_id continuous_const fun x hx ↦ ?_
  rw [hx]
  simp only [hab.le, ↓reduceIte]
  field_simp [ha0.ne']; ring

/-- Involution of `unitInterval` swapping two interior points `u, v ∈ (0, 1)`. -/
private def swapUnitInterval (u v : I) (hu : 0 < (u : ℝ) ∧ (u : ℝ) < 1)
    (hv : 0 < (v : ℝ) ∧ (v : ℝ) < 1) :
    { h : I ≃ₜ I // h u = v ∧ h v = u } := by
  by_cases huv : u = v
  · exact ⟨Homeomorph.refl I, by simp only [huv, Homeomorph.refl_apply, id_eq, and_self]⟩
  · have hmk : ∀ (a b : I), 0 < (a : ℝ) → (a : ℝ) < (b : ℝ) → (b : ℝ) < 1 →
        { h : I ≃ₜ I // h a = b ∧ h b = a } := fun a b ha0 hab hb1 ↦
      let f : I → I := fun x ↦
        ⟨swapRaw a b x,
          swapRaw_mem_unit ha0 hab hb1 (unitInterval.nonneg x) (unitInterval.le_one x)⟩
      let h : I ≃ₜ I :=
        { toFun := f
          invFun := f
          left_inv := fun x ↦ Subtype.ext (swapRaw_invol ha0 hab hb1)
          right_inv := fun x ↦ Subtype.ext (swapRaw_invol ha0 hab hb1)
          continuous_toFun :=
            ((continuous_swapRaw' ha0 hab hb1).comp continuous_subtypeVal).subtype_mk _
          continuous_invFun :=
            ((continuous_swapRaw' ha0 hab hb1).comp continuous_subtypeVal).subtype_mk _ }
      ⟨h, Subtype.ext (by
          change swapRaw a b a = (b : ℝ)
          simp only [swapRaw, le_refl, ↓reduceIte]; field_simp [ha0.ne']; ring),
        Subtype.ext (by
          change swapRaw a b b = (a : ℝ)
          simp only [swapRaw, not_le.2 hab, le_refl, ↓reduceIte]; ring)⟩
    by_cases hlt : (u : ℝ) < (v : ℝ)
    · exact hmk u v hu.1 hlt hv.2
    · have hgt : (v : ℝ) < (u : ℝ) :=
        lt_of_le_of_ne (not_lt.1 hlt) (fun h ↦ huv (Subtype.ext h.symm))
      obtain ⟨h, h1, h2⟩ := hmk v u hv.1 hgt hu.2
      exact ⟨h, h2, h1⟩

/-- **Bihomogeneity of the Hilbert cube**: any two points of `ℕ → unitInterval` can be interchanged
by an autohomeomorphism. -/
theorem hilbertCube_bihomogeneous : BihomogeneousSpace (ℕ → unitInterval) := by
  refine ⟨fun p q ↦ ?_⟩
  obtain ⟨F, G, hF, hG, hleft, hright, _, hp, hq⟩ := exists_isotopy_to_pseudoInterior p q
  let H : (ℕ → I) ≃ₜ (ℕ → I) :=
    { toFun := fun x ↦ F (1, x)
      invFun := fun y ↦ G (1, y)
      left_inv := hleft 1
      right_inv := hright 1
      continuous_toFun := hF.comp (continuous_const.prodMk continuous_id)
      continuous_invFun := hG.comp (continuous_const.prodMk continuous_id) }
  let τ : (ℕ → I) ≃ₜ (ℕ → I) :=
    Homeomorph.piCongrRight fun n ↦ (swapUnitInterval (H p n) (H q n) (hp n) (hq n)).val
  refine ⟨H.trans (τ.trans H.symm), ?_, ?_⟩
  · simp only [Homeomorph.trans_apply]
    have hτp : τ (H p) = H q :=
      funext fun n ↦ (swapUnitInterval (H p n) (H q n) (hp n) (hq n)).property.1
    rw [hτp, H.symm_apply_apply]
  · simp only [Homeomorph.trans_apply]
    have hτq : τ (H q) = H p :=
      funext fun n ↦ (swapUnitInterval (H p n) (H q n) (hp n) (hq n)).property.2
    rw [hτq, H.symm_apply_apply]

/-- **Keller's theorem**: the Hilbert cube `ℕ → unitInterval` is homogeneous. -/
theorem hilbertCube_homogeneous : HomogeneousSpace (ℕ → unitInterval) :=
  ⟨fun p q ↦ let ⟨h, hpq, _⟩ := hilbertCube_bihomogeneous.out p q; ⟨h, hpq⟩⟩

end Homogeneity

/-! ### Part 4: Countable dense homogeneity of the Hilbert cube -/

section HilbertCubeCDH

/-- Two-piece linear homeomorphism of `[0, 1]` fixing `0` and `1` and sending `a` to `b`
(for `a, b ∈ (0, 1)`). -/
private def pl01 (a b x : ℝ) : ℝ :=
  if x ≤ a then x * b / a
  else b + (x - a) * (1 - b) / (1 - a)

private lemma pl01_self {a : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (x : ℝ) : pl01 a a x = x := by
  unfold pl01
  split_ifs
  · field_simp [ha0.ne']
  · have hne : 1 - a ≠ 0 := by linarith
    field_simp [hne]; ring

private lemma pl01_at_a {a b : ℝ} (ha0 : 0 < a) : pl01 a b a = b := by
  simp only [pl01, le_refl, ↓reduceIte]
  field_simp [ha0.ne']

private lemma pl01_mem_unit {a b x : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hb0 : 0 < b) (hb1 : b < 1)
    (hx0 : 0 ≤ x) (hx1 : x ≤ 1) : 0 ≤ pl01 a b x ∧ pl01 a b x ≤ 1 := by
  have h1a : 0 < 1 - a := by linarith
  have h1b : 0 < 1 - b := by linarith
  unfold pl01
  split_ifs with h
  · constructor
    · exact div_nonneg (mul_nonneg hx0 hb0.le) ha0.le
    · have hdiv : x * b / a ≤ b := by
        rw [div_le_iff₀ ha0]; nlinarith
      linarith
  · constructor
    · have : 0 ≤ (x - a) * (1 - b) / (1 - a) :=
        div_nonneg (mul_nonneg (by linarith) h1b.le) h1a.le
      linarith
    · have hdiv : (x - a) * (1 - b) / (1 - a) ≤ 1 - b := by
        rw [div_le_iff₀ h1a]; nlinarith
      linarith

private lemma pl01_inv {a b : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hb0 : 0 < b) (hb1 : b < 1)
    (x : ℝ) : pl01 b a (pl01 a b x) = x := by
  have h1a : 0 < 1 - a := by linarith
  have h1b : 0 < 1 - b := by linarith
  unfold pl01
  split_ifs with h1 h2 h3
  · field_simp [ha0.ne', hb0.ne']
  · exfalso
    apply h2
    rw [div_le_iff₀ ha0]; nlinarith
  · exfalso
    have : 0 < (x - a) * (1 - b) / (1 - a) := div_pos (mul_pos (by linarith) h1b) h1a
    linarith
  · field_simp [h1a.ne', h1b.ne']; ring

private lemma continuous_pl01_param {α : Type*} [TopologicalSpace α]
    {a b x : α → ℝ} (ha : Continuous a) (hb : Continuous b) (hx : Continuous x)
    (ha0 : ∀ u, 0 < a u) (ha1 : ∀ u, a u < 1) :
    Continuous (fun u ↦ pl01 (a u) (b u) (x u)) := by
  have hf : Continuous (fun u ↦ x u * b u / a u) :=
    (hx.mul hb).div ha fun u ↦ (ha0 u).ne'
  have hg : Continuous (fun u ↦ b u + (x u - a u) * (1 - b u) / (1 - a u)) :=
    hb.add (((hx.sub ha).mul (continuous_const.sub hb)).div (continuous_const.sub ha)
      fun u ↦ by linarith [ha1 u])
  refine Continuous.if_le hf hg hx ha fun u hu ↦ ?_
  rw [hu]
  field_simp [(ha0 u).ne']
  ring

/-- The center point `c = (1/2, 1/2, ...)` of the Hilbert cube. -/
private def cubeCenter : ℕ → I :=
  fun _ ↦ ⟨1 / 2, by norm_num, by norm_num⟩

/-- Ambient isotopy on `ℕ → unitInterval` starting at the identity and mapping `cubeCenter` to any
target point `y`. -/
private lemma exists_isotopy_center_to (y : ℕ → I) :
    ∃ (Ψ Ψinv : I × (ℕ → I) → (ℕ → I)),
      Continuous Ψ ∧ Continuous Ψinv ∧
      (∀ t z, Ψinv (t, Ψ (t, z)) = z) ∧
      (∀ t z, Ψ (t, Ψinv (t, z)) = z) ∧
      (∀ z, Ψ (0, z) = z) ∧
      Ψ (1, cubeCenter) = y := by
  obtain ⟨H, Hinv, hH_cont, hHinv_cont, hH_left, hH_right, hH_zero, hy_int, _⟩ :=
    exists_isotopy_to_pseudoInterior y y
  let w : ℕ → I := H (1, y)
  have hw_int : ∀ k, 0 < (w k : ℝ) ∧ (w k : ℝ) < 1 := hy_int
  let m : ℕ → I → ℝ := fun k t ↦ (1 - (t : ℝ)) * (1 / 2) + (t : ℝ) * (w k : ℝ)
  have hm_int : ∀ k t, 0 < m k t ∧ m k t < 1 := fun k t ↦ by
    have ht0 : 0 ≤ (t : ℝ) := unitInterval.nonneg t
    have ht1 : (t : ℝ) ≤ 1 := unitInterval.le_one t
    have hw0 : 0 < (w k : ℝ) := (hw_int k).1
    have hw1 : (w k : ℝ) < 1 := (hw_int k).2
    dsimp only [m]
    constructor
    · rcases ht0.eq_or_lt with h0 | h0
      · rw [← h0]; norm_num
      · nlinarith
    · rcases ht1.eq_or_lt with h1 | h1
      · rw [h1]; linarith
      · nlinarith
  have hm_cont : ∀ k, Continuous (m k) := fun k ↦
    ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)
  let L : I × (ℕ → I) → (ℕ → I) := fun u k ↦
    ⟨pl01 (1 / 2) (m k u.1) (u.2 k),
      pl01_mem_unit (by norm_num) (by norm_num) (hm_int k u.1).1 (hm_int k u.1).2
        (unitInterval.nonneg _) (unitInterval.le_one _)⟩
  let Linv : I × (ℕ → I) → (ℕ → I) := fun u k ↦
    ⟨pl01 (m k u.1) (1 / 2) (u.2 k),
      pl01_mem_unit (hm_int k u.1).1 (hm_int k u.1).2 (by norm_num) (by norm_num)
        (unitInterval.nonneg _) (unitInterval.le_one _)⟩
  have hL_cont : Continuous L := continuous_pi fun k ↦ Continuous.subtype_mk
    (continuous_pl01_param continuous_const ((hm_cont k).comp continuous_fst)
      (continuous_subtypeVal.comp ((continuous_apply k).comp continuous_snd))
      (fun _ ↦ by norm_num) (fun _ ↦ by norm_num)) _
  have hLinv_cont : Continuous Linv := continuous_pi fun k ↦ Continuous.subtype_mk
    (continuous_pl01_param ((hm_cont k).comp continuous_fst) continuous_const
      (continuous_subtypeVal.comp ((continuous_apply k).comp continuous_snd))
      (fun u ↦ (hm_int k u.1).1) (fun u ↦ (hm_int k u.1).2)) _
  have hL_left : ∀ t z, Linv (t, L (t, z)) = z := fun t z ↦ funext fun k ↦ Subtype.ext <|
    pl01_inv (by norm_num) (by norm_num) (hm_int k t).1 (hm_int k t).2 _
  have hL_right : ∀ t z, L (t, Linv (t, z)) = z := fun t z ↦ funext fun k ↦ Subtype.ext <|
    pl01_inv (hm_int k t).1 (hm_int k t).2 (by norm_num) (by norm_num) _
  have hL_zero : ∀ z, L (0, z) = z := fun z ↦ funext fun k ↦ Subtype.ext <| by
    have hm0 : m k 0 = 1 / 2 := by simp only [one_div, Icc.coe_zero, sub_zero, one_mul, zero_mul,
        add_zero, m]
    change pl01 (1 / 2) (m k 0) (z k) = (z k : ℝ)
    rw [hm0, pl01_self (by norm_num) (by norm_num)]
  have hL_one : L (1, cubeCenter) = w := funext fun k ↦ Subtype.ext <| by
    have hm1 : m k 1 = (w k : ℝ) := by simp only [one_div, Icc.coe_one, sub_self, zero_mul,
        one_mul, zero_add, m]
    change pl01 (1 / 2) (m k 1) (1 / 2) = (w k : ℝ)
    rw [hm1, pl01_at_a (by norm_num)]
  have hHinv_zero : ∀ z, Hinv (0, z) = z := fun z ↦ by
    calc Hinv (0, z) = Hinv (0, H (0, z)) := by rw [hH_zero]
      _ = z := hH_left 0 z
  let Ψ : I × (ℕ → I) → (ℕ → I) := fun u ↦ Hinv (u.1, L u)
  let Ψinv : I × (ℕ → I) → (ℕ → I) := fun u ↦ Linv (u.1, H u)
  refine ⟨Ψ, Ψinv,
    hHinv_cont.comp (continuous_fst.prodMk hL_cont),
    hLinv_cont.comp (continuous_fst.prodMk hH_cont),
    fun t z ↦ by simp only [hH_right, hL_left, Ψinv, Ψ],
    fun t z ↦ by simp only [hL_right, hH_left, Ψ, Ψinv],
    fun z ↦ by simp only [hHinv_zero, hL_zero, Ψ],
    by simp only [hL_one, hH_left, Ψ, w]⟩

/-- Local Banach-perturbation bump homeomorphism on a finite cube `Fin N → unitInterval` centered
at `(1/2, ..., 1/2)` and supported inside the open `L∞`-ball of radius `r ≤ 1 / 4`. -/
private lemma finCube_bump {N : ℕ} {r : ℝ} (hr0 : 0 < r) (hr4 : r ≤ 1 / 4)
    (y : Fin N → I) (hy : ∀ i : Fin N, |(y i : ℝ) - 1 / 2| < r / 2) :
    ∃ h : (Fin N → I) ≃ₜ (Fin N → I),
      h (fun _ ↦ ⟨1 / 2, by norm_num, by norm_num⟩) = y ∧
      ∀ z : Fin N → I, (∃ i : Fin N, r ≤ |(z i : ℝ) - 1 / 2|) → h z = z := by
  let cE : Fin N → ℝ := fun _ ↦ 1 / 2
  let yE : Fin N → ℝ := fun i ↦ (y i : ℝ)
  let v : Fin N → ℝ := yE - cE
  have hv : ‖v‖ ≤ r / 2 := by
    rw [pi_norm_le_iff_of_nonneg (by positivity)]
    intro i
    simpa [v, yE, cE, Real.norm_eq_abs] using (hy i).le
  let bump : (Fin N → ℝ) → ℝ := fun z ↦ max 0 (1 - ‖z - cE‖ / r)
  have hbump_cont : Continuous bump :=
    continuous_const.max
      (continuous_const.sub ((continuous_id.sub continuous_const).norm.div_const r))
  have hbump_lip : ∀ z w : Fin N → ℝ, ‖bump z • v - bump w • v‖ ≤ (1 / 2 : ℝ) * ‖z - w‖ := by
    intro z w
    rw [← sub_smul, norm_smul, Real.norm_eq_abs]
    have h1 : |bump z - bump w| ≤ |(1 - ‖z - cE‖ / r) - (1 - ‖w - cE‖ / r)| := by
      dsimp only [bump]
      rw [max_comm 0, max_comm 0]
      exact abs_max_sub_max_le_abs _ _ _
    have h2 : (1 - ‖z - cE‖ / r) - (1 - ‖w - cE‖ / r) = (‖w - cE‖ - ‖z - cE‖) / r := by ring
    rw [h2, abs_div, abs_of_pos hr0] at h1
    have h3 : |‖w - cE‖ - ‖z - cE‖| ≤ ‖z - w‖ := by
      have h4 := abs_norm_sub_norm_le (w - cE) (z - cE)
      have heq : (w - cE) - (z - cE) = w - z := by abel
      rw [heq, norm_sub_rev w z] at h4
      exact h4
    have hle : |bump z - bump w| ≤ ‖z - w‖ / r := h1.trans (div_le_div_of_nonneg_right h3 hr0.le)
    calc |bump z - bump w| * ‖v‖ ≤ (‖z - w‖ / r) * (r / 2) :=
          mul_le_mul hle hv (norm_nonneg v) (div_nonneg (norm_nonneg _) hr0.le)
      _ = (1 / 2 : ℝ) * ‖z - w‖ := by field_simp [hr0.ne']
  let fE : (Fin N → ℝ) → (Fin N → ℝ) := fun z ↦ z + bump z • v
  let T : (Fin N → ℝ) → (Fin N → ℝ) → (Fin N → ℝ) := fun w z ↦ w - bump z • v
  have hT_contr : ∀ w, ContractingWith (1 / 2 : ℝ≥0) (T w) := fun w ↦ by
    refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun z₁ z₂ ↦ ?_⟩
    rw [dist_eq_norm, dist_eq_norm]
    have heq : T w z₁ - T w z₂ = -(bump z₁ • v - bump z₂ • v) := by dsimp only [T]; abel
    rw [heq, norm_neg]
    exact hbump_lip z₁ z₂
  let gE : (Fin N → ℝ) → (Fin N → ℝ) := fun w ↦ (hT_contr w).fixedPoint (T w)
  have hrightE : ∀ w, fE (gE w) = w := fun w ↦ by
    have hfix : w - bump (gE w) • v = gE w := (hT_contr w).fixedPoint_isFixedPt
    change gE w + bump (gE w) • v = w
    exact (eq_add_of_sub_eq hfix).symm
  have hleftE : ∀ z, gE (fE z) = z := fun z ↦ by
    have hfix : IsFixedPt (T (fE z)) z := by change fE z - bump z • v = z; dsimp only [fE]; abel
    exact ((hT_contr (fE z)).fixedPoint_unique hfix).symm
  have hfE_cont : Continuous fE := continuous_id.add (hbump_cont.smul continuous_const)
  have hgE_cont : Continuous gE := by
    refine LipschitzWith.continuous (K := 2) (LipschitzWith.of_dist_le_mul fun w₁ w₂ ↦ ?_)
    rw [dist_eq_norm, dist_eq_norm]
    have h1 : gE w₁ = w₁ - bump (gE w₁) • v := ((hT_contr w₁).fixedPoint_isFixedPt).symm
    have h2 : gE w₂ = w₂ - bump (gE w₂) • v := ((hT_contr w₂).fixedPoint_isFixedPt).symm
    have heq : gE w₁ - gE w₂ = (w₁ - w₂) - (bump (gE w₁) • v - bump (gE w₂) • v) := by
      conv_lhs => rw [h1, h2]
      abel
    have hle : ‖gE w₁ - gE w₂‖ ≤ ‖w₁ - w₂‖ + (1 / 2 : ℝ) * ‖gE w₁ - gE w₂‖ :=
      calc ‖gE w₁ - gE w₂‖
          = ‖(w₁ - w₂) - (bump (gE w₁) • v - bump (gE w₂) • v)‖ := congrArg norm heq
        _ ≤ ‖w₁ - w₂‖ + ‖bump (gE w₁) • v - bump (gE w₂) • v‖ := norm_sub_le _ _
        _ ≤ ‖w₁ - w₂‖ + (1 / 2 : ℝ) * ‖gE w₁ - gE w₂‖ :=
            add_le_add le_rfl (hbump_lip (gE w₁) (gE w₂))
    norm_num; linarith
  have hfE_out : ∀ z, r ≤ ‖z - cE‖ → fE z = z := fun z hz ↦ by
    have h1 : 1 ≤ ‖z - cE‖ / r := (one_le_div hr0).2 hz
    have hb0 : bump z = 0 := max_eq_left (by linarith)
    simp only [hb0, zero_smul, add_zero, fE]
  have hgE_out : ∀ w, r ≤ ‖w - cE‖ → gE w = w := fun w hw ↦ by
    calc gE w = gE (fE w) := by rw [hfE_out w hw]
      _ = w := hleftE w
  have hfE_ball : ∀ z, ‖z - cE‖ < r → ‖fE z - cE‖ < r := fun z hz ↦ by
    by_contra hge; push Not at hge
    have h1 : gE (fE z) = fE z := hgE_out (fE z) hge
    rw [hleftE] at h1
    rw [← h1] at hge
    linarith
  have hgE_ball : ∀ w, ‖w - cE‖ < r → ‖gE w - cE‖ < r := fun w hw ↦ by
    by_contra hge; push Not at hge
    have h1 : fE (gE w) = gE w := hfE_out (gE w) hge
    rw [hrightE] at h1
    rw [← h1] at hge
    linarith
  have hball_unit : ∀ u : Fin N → ℝ, ‖u - cE‖ < r → ∀ i, 0 ≤ u i ∧ u i ≤ 1 := fun u hu i ↦ by
    have hi : |u i - 1 / 2| < r := by
      have := (norm_le_pi_norm (u - cE) i).trans_lt hu
      simpa only [one_div, gt_iff_lt, Pi.sub_apply, Real.norm_eq_abs, cE] using this
    rw [abs_lt] at hi
    exact ⟨by linarith, by linarith⟩
  have hfE_unit : ∀ (z : Fin N → I) (i : Fin N),
      0 ≤ fE (fun j ↦ (z j : ℝ)) i ∧ fE (fun j ↦ (z j : ℝ)) i ≤ 1 := by
    intro z i
    by_cases hb : ‖(fun j ↦ (z j : ℝ)) - cE‖ < r
    · exact hball_unit _ (hfE_ball _ hb) i
    · rw [hfE_out _ (not_lt.1 hb)]
      exact ⟨unitInterval.nonneg _, unitInterval.le_one _⟩
  have hgE_unit : ∀ (w : Fin N → I) (i : Fin N),
      0 ≤ gE (fun j ↦ (w j : ℝ)) i ∧ gE (fun j ↦ (w j : ℝ)) i ≤ 1 := by
    intro w i
    by_cases hb : ‖(fun j ↦ (w j : ℝ)) - cE‖ < r
    · exact hball_unit _ (hgE_ball _ hb) i
    · rw [hgE_out _ (not_lt.1 hb)]
      exact ⟨unitInterval.nonneg _, unitInterval.le_one _⟩
  let emb : (Fin N → I) → (Fin N → ℝ) := fun z i ↦ (z i : ℝ)
  have hemb_cont : Continuous emb :=
    continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)
  let h : (Fin N → I) ≃ₜ (Fin N → I) :=
    { toFun := fun z i ↦ ⟨fE (emb z) i, hfE_unit z i⟩
      invFun := fun w i ↦ ⟨gE (emb w) i, hgE_unit w i⟩
      left_inv := fun z ↦ funext fun i ↦ Subtype.ext (congrFun (hleftE (emb z)) i)
      right_inv := fun w ↦ funext fun i ↦ Subtype.ext (congrFun (hrightE (emb w)) i)
      continuous_toFun := continuous_pi fun i ↦
        ((continuous_apply i).comp (hfE_cont.comp hemb_cont)).subtype_mk _
      continuous_invFun := continuous_pi fun i ↦
        ((continuous_apply i).comp (hgE_cont.comp hemb_cont)).subtype_mk _ }
  refine ⟨h, funext fun i ↦ Subtype.ext ?_, fun z ⟨i, hi⟩ ↦ funext fun j ↦ Subtype.ext ?_⟩
  · change cE i + bump cE • v i = (y i : ℝ)
    have hbc : bump cE = 1 := by simp only [sub_self, norm_zero, zero_div, sub_zero, zero_le_one,
        sup_of_le_right, bump]
    rw [hbc]
    simp only [one_div, Pi.sub_apply, smul_eq_mul, one_mul, add_sub_cancel, cE, v, yE]
  · change fE (emb z) j = (z j : ℝ)
    have hnorm : r ≤ ‖emb z - cE‖ :=
      hi.trans (by simpa [emb, cE, Real.norm_eq_abs] using norm_le_pi_norm (emb z - cE) i)
    exact congrFun (hfE_out (emb z) hnorm) j

/-- Local bump homeomorphism at `cubeCenter` on the Hilbert cube `ℕ → unitInterval`. -/
private lemma hilbertCube_local_bump_center (U : Set (ℕ → I)) (hUo : IsOpen U)
    (hcU : cubeCenter ∈ U) :
    ∃ V : Set (ℕ → I), IsOpen V ∧ cubeCenter ∈ V ∧ V ⊆ U ∧
      ∀ y ∈ V, ∃ h : (ℕ → I) ≃ₜ (ℕ → I), h cubeCenter = y ∧ ∀ z ∉ U, h z = z := by
  have hmem : U ∈ 𝓝 cubeCenter := hUo.mem_nhds hcU
  rw [nhds_pi, Filter.mem_pi'] at hmem
  obtain ⟨s, t, ht, htsub⟩ := hmem
  have hrad : ∀ i : ℕ, i ∈ s → ∃ r : ℝ, 0 < r ∧ Metric.ball (cubeCenter i) r ⊆ t i :=
    fun i _ ↦ Metric.mem_nhds_iff.1 (ht i)
  let N : ℕ := s.sup (id : ℕ → ℕ) + 1
  have hltN : ∀ i ∈ s, i < N := fun i hi ↦ Nat.lt_succ_of_le (Finset.le_sup (f := (id : ℕ → ℕ)) hi)
  have hpick : ∀ i : Fin N, ∃ r : ℝ, 0 < r ∧
      (i.val ∈ s → Metric.ball (cubeCenter i.val) r ⊆ t i.val) := by
    intro i
    by_cases hi : i.val ∈ s
    · obtain ⟨r, hr, hsub⟩ := hrad i.val hi
      exact ⟨r, hr, fun _ ↦ hsub⟩
    · exact ⟨1, zero_lt_one, fun h ↦ (hi h).elim⟩
  choose rvec hrpos hrsub using hpick
  let r₀ : ℝ := (Finset.univ.image rvec : Finset ℝ).min'
    ⟨rvec ⟨0, Nat.succ_pos _⟩, Finset.mem_image_of_mem _ (Finset.mem_univ _)⟩
  have hr₀_pos : 0 < r₀ := by
    have hr₀_mem : r₀ ∈ (Finset.univ.image rvec : Finset ℝ) := Finset.min'_mem _ _
    obtain ⟨i, _, hi⟩ := Finset.mem_image.1 hr₀_mem
    exact hi ▸ hrpos i
  have hr₀_le : ∀ i : Fin N, r₀ ≤ rvec i := fun i ↦
    Finset.min'_le _ (rvec i) (Finset.mem_image_of_mem rvec (Finset.mem_univ i))
  let r : ℝ := min r₀ (1 / 4)
  have hr_pos : 0 < r := lt_min hr₀_pos (by norm_num)
  have hr_le4 : r ≤ 1 / 4 := min_le_right _ _
  have hr_le_rvec : ∀ i : Fin N, r ≤ rvec i := fun i ↦ (min_le_left _ _).trans (hr₀_le i)
  let W : Set (ℕ → I) := {z | ∀ i : Fin N, |(z i.val : ℝ) - 1 / 2| < r}
  have hWU : W ⊆ U := by
    intro z hz
    apply htsub
    intro i hi
    have hiN : i < N := hltN i hi
    apply hrsub ⟨i, hiN⟩ hi
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    exact (hz ⟨i, hiN⟩).trans_le (hr_le_rvec ⟨i, hiN⟩)
  let V : Set (ℕ → I) := {z | ∀ i : Fin N, |(z i.val : ℝ) - 1 / 2| < r / 2}
  have hVo : IsOpen V := by
    have heq : V = ⋂ i : Fin N, {z : ℕ → I | |(z i.val : ℝ) - 1 / 2| < r / 2} := by
      ext z; simp only [one_div, mem_ofPred_eq, mem_iInter, V]
    rw [heq]
    exact isOpen_iInter_of_finite fun i ↦ isOpen_lt
      (((continuous_subtypeVal.comp (continuous_apply i.val)).sub continuous_const).abs)
      continuous_const
  have hcV : cubeCenter ∈ V := fun i ↦ by
    change |(1 / 2 : ℝ) - 1 / 2| < r / 2
    simpa only [one_div, sub_self, abs_zero, Nat.ofNat_pos,
        div_pos_iff_of_pos_right] using half_pos hr_pos
  have hVU : V ⊆ U := fun z hz ↦ hWU fun i ↦ lt_trans (hz i) (half_lt_self hr_pos)
  refine ⟨V, hVo, hcV, hVU, fun y hy ↦ ?_⟩
  let proj : (ℕ → I) → (Fin N → I) := fun z i ↦ z i.val
  have hproj_cont : Continuous proj := continuous_pi fun i ↦ continuous_apply i.val
  obtain ⟨bCube, hbCube_c, hbCube_out⟩ := finCube_bump hr_pos hr_le4 (proj y) hy
  let hHead : (ℕ → I) ≃ₜ (ℕ → I) :=
    { toFun := fun z k ↦ if hk : k < N then bCube (proj z) ⟨k, hk⟩ else z k
      invFun := fun z k ↦ if hk : k < N then bCube.symm (proj z) ⟨k, hk⟩ else z k
      left_inv := fun z ↦ funext fun k ↦ by
        have hp : proj (fun j ↦ if hj : j < N then bCube (proj z) ⟨j, hj⟩ else z j) =
            bCube (proj z) := funext fun i ↦ by simp only [i.isLt, ↓reduceDIte, Fin.eta, proj]
        by_cases hk : k < N
        · simp only [hk, ↓reduceDIte, hp, Homeomorph.symm_apply_apply, proj]
        · simp only [hk, ↓reduceDIte]
      right_inv := fun z ↦ funext fun k ↦ by
        have hp : proj (fun j ↦ if hj : j < N then bCube.symm (proj z) ⟨j, hj⟩ else z j) =
            bCube.symm (proj z) := funext fun i ↦ by simp only [i.isLt, ↓reduceDIte, Fin.eta, proj]
        by_cases hk : k < N
        · simp only [hk, ↓reduceDIte, hp, Homeomorph.apply_symm_apply, proj]
        · simp only [hk, ↓reduceDIte]
      continuous_toFun := continuous_pi fun k ↦ by
        by_cases hk : k < N
        · simp only [hk, ↓reduceDIte]
          exact (continuous_apply ⟨k, hk⟩).comp (bCube.continuous.comp hproj_cont)
        · simp only [hk, ↓reduceDIte]
          exact continuous_apply k
      continuous_invFun := continuous_pi fun k ↦ by
        by_cases hk : k < N
        · simp only [hk, ↓reduceDIte]
          exact (continuous_apply ⟨k, hk⟩).comp (bCube.symm.continuous.comp hproj_cont)
        · simp only [hk, ↓reduceDIte]
          exact continuous_apply k }
  let shift : (ℕ → I) → (ℕ → I) := fun z j ↦ z (N + j)
  have hshift_cont : Continuous shift := continuous_pi fun j ↦ continuous_apply (N + j)
  obtain ⟨Ψ, Ψinv, hΨ_cont, hΨinv_cont, hΨ_left, hΨ_right, hΨ_zero, hΨ_one⟩ :=
    exists_isotopy_center_to (shift y)
  let cE : Fin N → ℝ := fun _ ↦ 1 / 2
  let emb : (Fin N → I) → (Fin N → ℝ) := fun u i ↦ (u i : ℝ)
  have hemb_cont : Continuous emb :=
    continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)
  let lamRaw : (Fin N → I) → ℝ := fun u ↦ max 0 (min 1 (2 - 2 * ‖emb u - cE‖ / r))
  have hlam_mem : ∀ u, 0 ≤ lamRaw u ∧ lamRaw u ≤ 1 := fun u ↦
    ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩
  let lam : (Fin N → I) → I := fun u ↦ ⟨lamRaw u, hlam_mem u⟩
  have hlam_cont : Continuous lam := Continuous.subtype_mk
    (continuous_const.max (continuous_const.min (continuous_const.sub
      ((continuous_const.mul (hemb_cont.sub continuous_const).norm).div_const r)))) _
  have hlam_y : lam (proj y) = 1 := Subtype.ext <| by
    change max 0 (min 1 (2 - 2 * ‖emb (proj y) - cE‖ / r)) = 1
    have hnorm : ‖emb (proj y) - cE‖ ≤ r / 2 := by
      rw [pi_norm_le_iff_of_nonneg (by positivity)]
      intro i
      simpa only [one_div, Pi.sub_apply, Real.norm_eq_abs, emb, proj, cE] using (hy i).le
    have hle : 2 * ‖emb (proj y) - cE‖ / r ≤ 1 := by
      rw [div_le_one hr_pos]; linarith
    rw [min_eq_left (by linarith), max_eq_right zero_le_one]
  have hlam_out : ∀ z ∉ W, lam (proj z) = 0 := fun z hzW ↦ Subtype.ext <| by
    change max 0 (min 1 (2 - 2 * ‖emb (proj z) - cE‖ / r)) = 0
    have hex : ∃ i : Fin N, r ≤ |(z i.val : ℝ) - 1 / 2| := by
      by_contra hall; push Not at hall; exact hzW hall
    obtain ⟨i, hi⟩ := hex
    have hnorm : r ≤ ‖emb (proj z) - cE‖ :=
      hi.trans (by
        simpa [emb, proj, cE, Real.norm_eq_abs] using norm_le_pi_norm (emb (proj z) - cE) i)
    have hge : 2 ≤ 2 * ‖emb (proj z) - cE‖ / r := by
      rw [le_div_iff₀ hr_pos]; linarith
    rw [min_eq_right (by linarith), max_eq_left (by linarith)]
  let hTail : (ℕ → I) ≃ₜ (ℕ → I) :=
    { toFun := fun z k ↦ if k < N then z k else Ψ (lam (proj z), shift z) (k - N)
      invFun := fun z k ↦ if k < N then z k else Ψinv (lam (proj z), shift z) (k - N)
      left_inv := fun z ↦ funext fun k ↦ by
        have hp : proj (fun j ↦ if j < N then z j else Ψ (lam (proj z), shift z) (j - N)) =
            proj z := funext fun i ↦ by simp only [i.isLt, ↓reduceIte, proj]
        have hs : shift (fun j ↦ if j < N then z j else Ψ (lam (proj z), shift z) (j - N)) =
            Ψ (lam (proj z), shift z) := funext fun j ↦ by
          have hnot : ¬(N + j < N) := by omega
          simp only [hnot, ↓reduceIte, add_tsub_cancel_left, shift]
        by_cases hk : k < N
        · simp only [hk, ↓reduceIte]
        · simp only [hk, ↓reduceIte, hp, hs, hΨ_left]
          have hadd : N + (k - N) = k := by omega
          simp only [hadd, shift]
      right_inv := fun z ↦ funext fun k ↦ by
        have hp : proj (fun j ↦ if j < N then z j else Ψinv (lam (proj z), shift z) (j - N)) =
            proj z := funext fun i ↦ by simp only [i.isLt, ↓reduceIte, proj]
        have hs : shift (fun j ↦ if j < N then z j else Ψinv (lam (proj z), shift z) (j - N)) =
            Ψinv (lam (proj z), shift z) := funext fun j ↦ by
          have hnot : ¬(N + j < N) := by omega
          simp only [hnot, ↓reduceIte, add_tsub_cancel_left, shift]
        by_cases hk : k < N
        · simp only [hk, ↓reduceIte]
        · simp only [hk, ↓reduceIte, hp, hs, hΨ_right]
          have hadd : N + (k - N) = k := by omega
          simp only [hadd, shift]
      continuous_toFun := continuous_pi fun k ↦ by
        by_cases hk : k < N
        · simp only [hk, ↓reduceIte]; exact continuous_apply k
        · simp only [hk, ↓reduceIte]
          exact (continuous_apply (k - N)).comp
            (hΨ_cont.comp ((hlam_cont.comp hproj_cont).prodMk hshift_cont))
      continuous_invFun := continuous_pi fun k ↦ by
        by_cases hk : k < N
        · simp only [hk, ↓reduceIte]; exact continuous_apply k
        · simp only [hk, ↓reduceIte]
          exact (continuous_apply (k - N)).comp
            (hΨinv_cont.comp ((hlam_cont.comp hproj_cont).prodMk hshift_cont)) }
  have hHead_apply : ∀ z k, hHead z k = if hk : k < N then bCube (proj z) ⟨k, hk⟩ else z k :=
    fun _ _ ↦ rfl
  refine ⟨hHead.trans hTail, funext fun k ↦ ?_, fun z hzU ↦ ?_⟩
  · have hHead_proj : proj (hHead cubeCenter) = proj y := funext fun i ↦ by
      change hHead cubeCenter i.val = y i.val
      rw [hHead_apply, dite_eq_left i.isLt]
      have hpc : proj cubeCenter = fun _ ↦ ⟨1 / 2, by norm_num, by norm_num⟩ := rfl
      rw [hpc, hbCube_c]
    have hHead_shift : shift (hHead cubeCenter) = cubeCenter := funext fun j ↦ by
      have hnot : ¬(N + j < N) := by omega
      simp only [hHead_apply, hnot, ↓reduceDIte, cubeCenter, one_div, shift]
    simp only [Homeomorph.trans_apply]
    change (if k < N then hHead cubeCenter k else
        Ψ (lam (proj (hHead cubeCenter)), shift (hHead cubeCenter)) (k - N)) = y k
    by_cases hk : k < N
    · simp only [hk, ↓reduceIte]
      have := congrFun hHead_proj ⟨k, hk⟩
      simpa only using this
    · simp only [hk, ↓reduceIte, hHead_proj, hHead_shift, hlam_y, hΨ_one]
      have hadd : N + (k - N) = k := by omega
      simp only [hadd, shift]
  · have hzW : z ∉ W := fun hzW ↦ hzU (hWU hzW)
    have hHead_z : hHead z = z := funext fun k ↦ by
      rw [hHead_apply]
      by_cases hk : k < N
      · have hex : ∃ i : Fin N, r ≤ |(proj z i : ℝ) - 1 / 2| := by
          by_contra hall; push Not at hall; exact hzW hall
        simp only [hk, ↓reduceDIte, hbCube_out (proj z) hex, proj]
      · simp only [hk, ↓reduceDIte]
    simp only [Homeomorph.trans_apply, hHead_z]
    funext k
    change (if k < N then z k else Ψ (lam (proj z), shift z) (k - N)) = z k
    by_cases hk : k < N
    · simp only [hk, ↓reduceIte]
    · simp only [hk, ↓reduceIte, hlam_out z hzW, hΨ_zero]
      have hadd : N + (k - N) = k := by omega
      simp only [hadd, shift]

/-- **Countable dense homogeneity of the Hilbert cube**: any two countable dense subsets of
`ℕ → unitInterval` are equivalent under an autohomeomorphism. -/
theorem hilbertCube_countableDenseHomogeneous :
    CountableDenseHomogeneousSpace (ℕ → unitInterval) := by
  refine cdh_of_local_bump_homeomorphs fun x U hUo hxU ↦ ?_
  obtain ⟨g, hgx⟩ := hilbertCube_homogeneous.out cubeCenter x
  let U₀ : Set (ℕ → I) := g ⁻¹' U
  have hU₀o : IsOpen U₀ := hUo.preimage g.continuous
  have hcU₀ : cubeCenter ∈ U₀ := by change g cubeCenter ∈ U; rw [hgx]; exact hxU
  obtain ⟨V₀, hV₀o, hcV₀, hV₀U₀, hV₀bump⟩ := hilbertCube_local_bump_center U₀ hU₀o hcU₀
  refine ⟨g '' V₀, g.isOpenMap _ hV₀o, ⟨cubeCenter, hcV₀, hgx⟩,
    by rintro _ ⟨z, hz, rfl⟩; exact hV₀U₀ hz, fun y ⟨y₀, hy₀, hy⟩ ↦ ?_⟩
  subst hy
  obtain ⟨h₀, hh₀c, hh₀supp⟩ := hV₀bump y₀ hy₀
  refine ⟨g.symm.trans (h₀.trans g), ?_, fun z hzU ↦ ?_⟩
  · simp only [Homeomorph.trans_apply]
    have hsymm : g.symm x = cubeCenter := g.injective (by simp [hgx])
    rw [hsymm, hh₀c]
  · simp only [Homeomorph.trans_apply]
    have hnotU₀ : g.symm z ∉ U₀ := fun hmem ↦ hzU (by simpa [U₀] using hmem)
    rw [hh₀supp (g.symm z) hnotU₀, g.apply_symm_apply]

end HilbertCubeCDH

end TopologyByExample.PolishSpaces

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import TopologyByExample.Spaces.ClusterSequenceBase

/-!
# Circle-line wedge half-plane with a cofinite-cluster sequence (`Y_D(G_∞)`)

Let `G_∞ ⊆ ℝ³` be the `z`-axis `L = {(0, 0, t) | t ∈ ℝ}` with a circle of radius `1/4`
`C_n = {(0, y, t) | (y + 1/4)² + (t - n)² = (1/4)²}` tangent at `(0, 0, n)` for each `n : ℤ`,
and let `H = {(x, y, 0) | y ≥ 0}` be the closed upper half-plane in the `xy`-plane, meeting
`G_∞` only at the origin `(0, 0, 0)`. The space `Y_D(G_∞)` equips `E = G_∞ ∪ H` with the
cofinite-cluster topology on the closed discrete sequence `D = {(0, n + 2, 0) | n : ℕ}`.

## Main definitions

* `TopologyByExample.CircleLineHalfPlaneCluster.CircleLineHalfPlane`:
  the metric wedge `G_∞ ∪ H ⊆ ℝ³`.
* `TopologyByExample.CircleLineHalfPlaneCluster.clusterData`: `ClusterData` for `Y_D(G_∞)`.
* `TopologyByExample.CircleLineHalfPlaneCluster.Space`: the space `Y_D(G_∞)`.

## Main statements

* `Space.instNonempty`, `Space.embeddedArcConnected`, `Space.semiregularSpace`,
  `Space.not_weakHausdorffSpace`, `Space.not_kTwoHausdorff`,
  `Space.not_locallyHausdorffSpace`, `Space.not_soberSpace`,
  `Space.not_homogeneousSpace`, `Space.not_finitelyGeneratedHomologySpace`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Metric
open TopologyByExample.ClusterSequence

namespace TopologyByExample.CircleLineHalfPlaneCluster

/-- The metric wedge `G_∞ ∪ H` embedded in `ℝ × ℝ × ℝ`. -/
abbrev CircleLineHalfPlane : Type :=
  {p : ℝ × ℝ × ℝ //
    (0 ≤ p.2.1 ∧ p.2.2 = 0) ∨
    (p.1 = 0 ∧ p.2.1 = 0) ∨
    (p.1 = 0 ∧ ∃ n : ℤ, (p.2.1 + 1 / 4) ^ 2 + (p.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2)}

namespace CircleLineHalfPlane

/-- The wedge point `(0, 0, 0)`. -/
def origin : CircleLineHalfPlane := ⟨(0, 0, 0), Or.inl ⟨le_rfl, rfl⟩⟩

/-- The integer point `(0, 0, n)` on the line `L`. -/
def intPt (n : ℤ) : CircleLineHalfPlane := ⟨(0, 0, (n : ℝ)), Or.inr (Or.inl ⟨rfl, rfl⟩)⟩

/-- A point `(0, 0, 1)` on `L` outside `H`, used to witness non-homogeneity. -/
def lineOne : CircleLineHalfPlane := intPt 1

/-- The `n`-th point `(0, n + 2, 0)` of the cluster sequence `D` in `H`. -/
def dPt (n : ℕ) : CircleLineHalfPlane := ⟨(0, (n : ℝ) + 2, 0), Or.inl ⟨by positivity, rfl⟩⟩

/-- An auxiliary point `(3/2, 1, 0)` in `H` (unused absorbing point since `B = ∅`). -/
def zPt : CircleLineHalfPlane := ⟨(3 / 2, 1, 0), Or.inl ⟨by norm_num, rfl⟩⟩

theorem hdSep (m n : ℕ) (hne : m ≠ n) : 1 ≤ dist (dPt m) (dPt n) := by
  change 1 ≤ dist ((0 : ℝ), ((m : ℝ) + 2, (0 : ℝ))) ((0 : ℝ), ((n : ℝ) + 2, (0 : ℝ)))
  rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg, Prod.dist_eq, dist_self,
    max_eq_left dist_nonneg, Real.dist_eq]
  have hdiff : |(m : ℝ) - (n : ℝ)| ≥ 1 := by
    rcases lt_or_gt_of_ne hne with h | h
    · have : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast h
      rw [abs_of_neg (by linarith)]; linarith
    · have : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast h
      rw [abs_of_pos (by linarith)]; linarith
  have : ((m : ℝ) + 2) - ((n : ℝ) + 2) = (m : ℝ) - (n : ℝ) := by ring
  rw [this]; exact hdiff

theorem hzSep (n : ℕ) : 1 ≤ dist zPt (dPt n) := by
  change 1 ≤ dist ((3 / 2 : ℝ), ((1 : ℝ), (0 : ℝ))) ((0 : ℝ), ((n : ℝ) + 2, (0 : ℝ)))
  rw [Prod.dist_eq]
  refine le_trans ?_ (le_max_left _ _)
  rw [Real.dist_eq]
  norm_num

theorem hdNotIsolated (n : ℕ) (r : ℝ) (hr : 0 < r) :
    ∃ y ∈ Metric.ball (dPt n) r, y ≠ dPt n := by
  let y : CircleLineHalfPlane := ⟨(r / 2, (n : ℝ) + 2, 0), Or.inl ⟨by positivity, rfl⟩⟩
  refine ⟨y, ?_, ?_⟩
  · rw [Metric.mem_ball]
    change dist ((r / 2 : ℝ), ((n : ℝ) + 2, (0 : ℝ))) ((0 : ℝ), ((n : ℝ) + 2, (0 : ℝ))) < r
    rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq, sub_zero,
      abs_of_pos (by linarith)]
    linarith
  · intro h
    have hx : r / 2 = 0 := congrArg (fun p : CircleLineHalfPlane ↦ p.val.1) h
    linarith

/-! ### Concatenation helper and basic paths -/

/-- Concatenation of two injective paths that meet only at their junction is injective. -/
theorem pathTrans_injective {X : Type*} [TopologicalSpace X] {a b c : X}
    (p : Path a b) (q : Path b c)
    (hp : Function.Injective p) (hq : Function.Injective q)
    (hmeet : ∀ s t : unitInterval, p s = q t → s = 1 ∧ t = 0) :
    Function.Injective (p.trans q) := by
  intro s t hst
  by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
  · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
    have := hp hst
    ext; have := congrArg Subtype.val this; dsimp at this; linarith
  · push Not at ht
    simp only [Path.trans_apply, hs, not_le.mpr ht, ↓reduceDIte] at hst
    have ⟨_, h2⟩ := hmeet _ _ hst
    have : 2 * (t : ℝ) - 1 = 0 := congrArg Subtype.val h2
    linarith
  · push Not at hs
    simp only [Path.trans_apply, not_le.mpr hs, ht, ↓reduceDIte] at hst
    have ⟨_, h2⟩ := hmeet _ _ hst.symm
    have : 2 * (s : ℝ) - 1 = 0 := congrArg Subtype.val h2
    linarith
  · push Not at hs ht
    simp only [Path.trans_apply, not_le.mpr hs, not_le.mpr ht, ↓reduceDIte] at hst
    have := hq hst
    ext; have := congrArg Subtype.val this; dsimp at this; linarith

/-- Straight segment in the upper half-plane `H`. -/
def halfPlaneSeg {a b : CircleLineHalfPlane}
    (ha : 0 ≤ a.val.2.1 ∧ a.val.2.2 = 0) (hb : 0 ≤ b.val.2.1 ∧ b.val.2.2 = 0) :
    Path a b where
  toFun t :=
    ⟨((1 - (t : ℝ)) * a.val.1 + (t : ℝ) * b.val.1,
      (1 - (t : ℝ)) * a.val.2.1 + (t : ℝ) * b.val.2.1, 0),
      Or.inl ⟨add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) ha.1)
        (mul_nonneg t.property.1 hb.1), rfl⟩⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.prodMk (by fun_prop)
      (Continuous.prodMk (by fun_prop) continuous_const)) _
  source' := by ext <;> simp [ha.2]
  target' := by ext <;> simp [hb.2]

theorem halfPlaneSeg_injective {a b : CircleLineHalfPlane}
    (ha : 0 ≤ a.val.2.1 ∧ a.val.2.2 = 0) (hb : 0 ≤ b.val.2.1 ∧ b.val.2.2 = 0)
    (hab : a ≠ b) : Function.Injective (halfPlaneSeg ha hb) := by
  intro s t hst
  have hx : (1 - (s : ℝ)) * a.val.1 + (s : ℝ) * b.val.1 =
      (1 - (t : ℝ)) * a.val.1 + (t : ℝ) * b.val.1 :=
    congrArg (fun p : CircleLineHalfPlane ↦ p.val.1) hst
  have hy : (1 - (s : ℝ)) * a.val.2.1 + (s : ℝ) * b.val.2.1 =
      (1 - (t : ℝ)) * a.val.2.1 + (t : ℝ) * b.val.2.1 :=
    congrArg (fun p : CircleLineHalfPlane ↦ p.val.2.1) hst
  ext
  by_contra hne
  have h1 : a.val.1 = b.val.1 := by
    have : ((s : ℝ) - (t : ℝ)) * (b.val.1 - a.val.1) = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · exact (hne (sub_eq_zero.mp h)).elim
    · linarith
  have h2 : a.val.2.1 = b.val.2.1 := by
    have : ((s : ℝ) - (t : ℝ)) * (b.val.2.1 - a.val.2.1) = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · exact (hne (sub_eq_zero.mp h)).elim
    · linarith
  exact hab (Subtype.ext (Prod.ext h1 (Prod.ext h2 (ha.2.trans hb.2.symm))))

/-- Straight segment along the `z`-axis `L`. -/
def lineSeg {a b : CircleLineHalfPlane}
    (ha : a.val.1 = 0 ∧ a.val.2.1 = 0) (hb : b.val.1 = 0 ∧ b.val.2.1 = 0) :
    Path a b where
  toFun t :=
    ⟨(0, 0, (1 - (t : ℝ)) * a.val.2.2 + (t : ℝ) * b.val.2.2), Or.inr (Or.inl ⟨rfl, rfl⟩)⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.prodMk continuous_const
      (Continuous.prodMk continuous_const (by fun_prop))) _
  source' := by ext <;> simp [ha.1, ha.2]
  target' := by ext <;> simp [hb.1, hb.2]

theorem lineSeg_injective {a b : CircleLineHalfPlane}
    (ha : a.val.1 = 0 ∧ a.val.2.1 = 0) (hb : b.val.1 = 0 ∧ b.val.2.1 = 0)
    (hab : a ≠ b) : Function.Injective (lineSeg ha hb) := by
  intro s t hst
  have hz : (1 - (s : ℝ)) * a.val.2.2 + (s : ℝ) * b.val.2.2 =
      (1 - (t : ℝ)) * a.val.2.2 + (t : ℝ) * b.val.2.2 :=
    congrArg (fun p : CircleLineHalfPlane ↦ p.val.2.2) hst
  ext
  by_contra hne
  have h3 : a.val.2.2 = b.val.2.2 := by
    have : ((s : ℝ) - (t : ℝ)) * (b.val.2.2 - a.val.2.2) = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · exact (hne (sub_eq_zero.mp h)).elim
    · linarith
  exact hab (Subtype.ext (Prod.ext (ha.1.trans hb.1.symm) (Prod.ext (ha.2.trans hb.2.symm) h3)))

/-- Parametrisation of the `n`-th circle `C_n` by angle `θ ↦ (0, (cos θ - 1)/4, n + sin θ / 4)`. -/
def circleParam (n : ℤ) (θ : ℝ) : CircleLineHalfPlane :=
  ⟨(0, (Real.cos θ - 1) / 4, (n : ℝ) + Real.sin θ / 4),
    Or.inr (Or.inr ⟨rfl, n, by
      have h := Real.sin_sq_add_cos_sq θ
      nlinarith⟩)⟩

theorem continuous_circleParam (n : ℤ) : Continuous (circleParam n) := by
  refine Continuous.subtype_mk (Continuous.prodMk continuous_const
    (Continuous.prodMk ((Real.continuous_cos.sub continuous_const).div_const 4)
      (continuous_const.add (Real.continuous_sin.div_const 4)))) _

theorem circleParam_zero (n : ℤ) : circleParam n 0 = intPt n := by
  ext <;> simp [circleParam, intPt]

theorem circleParam_injOn (n : ℤ) : InjOn (circleParam n) (Ico 0 (2 * Real.pi)) := by
  intro θ₁ h₁ θ₂ h₂ heq
  have hcos : Real.cos θ₁ = Real.cos θ₂ := by
    have : (Real.cos θ₁ - 1) / 4 = (Real.cos θ₂ - 1) / 4 :=
      congrArg (fun p : CircleLineHalfPlane ↦ p.val.2.1) heq
    linarith
  have hsin : Real.sin θ₁ = Real.sin θ₂ := by
    have : (n : ℝ) + Real.sin θ₁ / 4 = (n : ℝ) + Real.sin θ₂ / 4 :=
      congrArg (fun p : CircleLineHalfPlane ↦ p.val.2.2) heq
    linarith
  have hexp : Complex.exp (θ₁ * Complex.I) = Complex.exp (θ₂ * Complex.I) := by
    rw [Complex.exp_mul_I, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
      ← Complex.ofReal_cos, ← Complex.ofReal_sin, hcos, hsin]
  rw [Complex.exp_eq_exp_iff_exists_int] at hexp
  obtain ⟨k, hk⟩ := hexp
  have hk' : θ₁ = θ₂ + k * (2 * Real.pi) := by
    have := congrArg Complex.im hk
    simp only [Complex.add_im, Complex.mul_im, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, mul_one, zero_mul, add_zero, Complex.intCast_re,
      Complex.intCast_im, Complex.re_ofNat, Complex.im_ofNat] at this
    linarith
  have hpi : 0 < 2 * Real.pi := by positivity
  have hk0 : k = 0 := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have : (k : ℝ) ≤ -1 := by exact_mod_cast Int.le_sub_one_of_lt hlt
      nlinarith [h₁.1, h₂.2]
    · have : (1 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hgt
      nlinarith [h₁.2, h₂.1]
  subst hk0
  simpa using hk'

theorem exists_angle_of_circle {p : CircleLineHalfPlane} {n : ℤ}
    (hx : p.val.1 = 0)
    (hC : (p.val.2.1 + 1 / 4) ^ 2 + (p.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2) :
    ∃ θ ∈ Ico 0 (2 * Real.pi), circleParam n θ = p := by
  let w : ℂ := ⟨4 * p.val.2.1 + 1, 4 * (p.val.2.2 - (n : ℝ))⟩
  have hnorm : ‖w‖ = 1 := by
    rw [Complex.norm_def, Complex.normSq_apply]
    have : (4 * p.val.2.1 + 1) * (4 * p.val.2.1 + 1) +
        (4 * (p.val.2.2 - (n : ℝ))) * (4 * (p.val.2.2 - (n : ℝ))) = 1 := by nlinarith
    simp only [w, this, Real.sqrt_one]
  have hw_ne : w ≠ 0 := by
    intro h; rw [h, norm_zero] at hnorm; norm_num at hnorm
  have hcos : Real.cos w.arg = 4 * p.val.2.1 + 1 := by
    have := Complex.cos_arg hw_ne; rw [hnorm, div_one] at this; exact this
  have hsin : Real.sin w.arg = 4 * (p.val.2.2 - (n : ℝ)) := by
    have := Complex.sin_arg w; rw [hnorm, div_one] at this; exact this
  by_cases hnonneg : 0 ≤ w.arg
  · refine ⟨w.arg, ⟨hnonneg, lt_of_le_of_lt (Complex.arg_le_pi w) (by linarith [Real.pi_pos])⟩, ?_⟩
    ext
    · exact hx.symm
    · dsimp [circleParam]; linarith
    · dsimp [circleParam]; linarith
  · push Not at hnonneg
    refine ⟨w.arg + 2 * Real.pi, ⟨by linarith [Complex.neg_pi_lt_arg w], by linarith⟩, ?_⟩
    ext
    · exact hx.symm
    · dsimp [circleParam]; rw [Real.cos_add_two_pi]; linarith
    · dsimp [circleParam]; rw [Real.sin_add_two_pi]; linarith

/-- Injective arc along the `n`-th circle `C_n`. -/
def circleArc (n : ℤ) (θ₁ θ₂ : ℝ) : Path (circleParam n θ₁) (circleParam n θ₂) where
  toFun t := circleParam n ((1 - (t : ℝ)) * θ₁ + (t : ℝ) * θ₂)
  continuous_toFun := (continuous_circleParam n).comp (by fun_prop)
  source' := by simp
  target' := by simp

theorem circleArc_injective (n : ℤ) {θ₁ θ₂ : ℝ} (h₁ : θ₁ ∈ Ico 0 (2 * Real.pi))
    (h₂ : θ₂ ∈ Ico 0 (2 * Real.pi)) (hne : θ₁ ≠ θ₂) :
    Function.Injective (circleArc n θ₁ θ₂) := by
  intro s t hst
  have hmem : ∀ u : unitInterval, (1 - (u : ℝ)) * θ₁ + (u : ℝ) * θ₂ ∈ Ico 0 (2 * Real.pi) := by
    intro u
    constructor
    · nlinarith [u.property.1, u.property.2, h₁.1, h₂.1]
    · rcases eq_or_lt_of_le u.property.1 with hu0 | hupos
      · rw [← hu0]; linarith [h₁.2]
      · nlinarith [u.property.2, h₁.2, h₂.2]
  have hangle := circleParam_injOn n (hmem s) (hmem t) hst
  have hmul : ((s : ℝ) - (t : ℝ)) * (θ₂ - θ₁) = 0 := by linarith
  ext
  rcases mul_eq_zero.mp hmul with h | h
  · exact sub_eq_zero.mp h
  · exact (hne (sub_eq_zero.mp h).symm).elim

/-- For `θ ∈ (0, 2π)`, `circleParam n θ` has strictly negative `y`-coordinate. -/
theorem circleParam_y_neg (n : ℤ) {θ : ℝ} (hθ : θ ∈ Ioo 0 (2 * Real.pi)) :
    (circleParam n θ).val.2.1 < 0 := by
  change (Real.cos θ - 1) / 4 < 0
  have hcos_lt : Real.cos θ < 1 := by
    by_contra hge; push Not at hge
    have hcos1 : Real.cos θ = 1 := le_antisymm (Real.cos_le_one _) hge
    have hsin0 : Real.sin θ = 0 := by
      have := Real.sin_sq_add_cos_sq θ
      nlinarith [sq_nonneg (Real.sin θ)]
    have heq : circleParam n θ = circleParam n 0 := by
      ext <;> simp [circleParam, hsin0, hcos1]
    have h0eq := circleParam_injOn n ⟨hθ.1.le, hθ.2⟩ ⟨le_rfl, by positivity⟩ heq
    linarith [hθ.1]
  linarith

/-! ### Injective paths between any two points of `CircleLineHalfPlane` -/

/-- Path from any point `a` of `L ∪ ⋃ C_n` to any point `b` of `L`, staying in `L ∪ C_n`
with `y ≤ 0`. -/
private theorem exists_inj_path_to_line {a b : CircleLineHalfPlane}
    (ha : (a.val.1 = 0 ∧ a.val.2.1 = 0) ∨
      (a.val.1 = 0 ∧ ∃ n : ℤ, (a.val.2.1 + 1 / 4) ^ 2 + (a.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2))
    (hb : b.val.1 = 0 ∧ b.val.2.1 = 0) (hab : a ≠ b) :
    ∃ p : Path a b, Function.Injective p ∧ ∀ t : unitInterval, (p t).val.2.1 ≤ 0 ∧
      ((p t).val.2.1 = 0 → (p t).val.1 = 0) ∧
      ((p t).val.2.1 < 0 →
        ∃ n : ℤ, (a.val.2.1 + 1 / 4) ^ 2 + (a.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2 ∧
          |(p t).val.2.2 - (n : ℝ)| ≤ 1 / 4) := by
  rcases ha with haL | ⟨hax, n, haC⟩
  · refine ⟨lineSeg haL hb, lineSeg_injective haL hb hab,
      fun t ↦ ⟨le_rfl, fun _ ↦ rfl, fun h ↦ (lt_irrefl _ h).elim⟩⟩
  · by_cases ha_int : a = intPt n
    · subst ha_int
      refine ⟨lineSeg ⟨rfl, rfl⟩ hb, lineSeg_injective ⟨rfl, rfl⟩ hb hab,
        fun t ↦ ⟨le_rfl, fun _ ↦ rfl, fun h ↦ (lt_irrefl _ h).elim⟩⟩
    · obtain ⟨θ, hθ, rfl⟩ := exists_angle_of_circle hax haC
      have hθpos : 0 < θ := lt_of_le_of_ne hθ.1 (fun h ↦ ha_int (by rw [← h, circleParam_zero]))
      let p₁ : Path (circleParam n θ) (intPt n) :=
        (circleArc n θ 0).cast rfl (circleParam_zero n).symm
      have hp₁_inj : Function.Injective p₁ :=
        circleArc_injective n hθ ⟨le_rfl, by positivity⟩ hθpos.ne'
      have hp₁_y : ∀ s : unitInterval, (s : ℝ) < 1 → (p₁ s).val.2.1 < 0 := by
        intro s hs
        have hmem : (1 - (s : ℝ)) * θ + (s : ℝ) * 0 ∈ Ioo 0 (2 * Real.pi) := by
          simp only [mul_zero, add_zero]
          exact ⟨mul_pos (by linarith) hθpos, by nlinarith [s.property.1, hθ.2]⟩
        exact circleParam_y_neg n hmem
      have hp₁_z : ∀ s : unitInterval, |(p₁ s).val.2.2 - (n : ℝ)| ≤ 1 / 4 := by
        intro s
        change |((n : ℝ) + Real.sin ((1 - (s : ℝ)) * θ + (s : ℝ) * 0) / 4) - (n : ℝ)| ≤ 1 / 4
        have hsin := Real.abs_sin_le_one ((1 - (s : ℝ)) * θ + (s : ℝ) * 0)
        have : ((n : ℝ) + Real.sin ((1 - (s : ℝ)) * θ + (s : ℝ) * 0) / 4) - (n : ℝ) =
            Real.sin ((1 - (s : ℝ)) * θ + (s : ℝ) * 0) / 4 := by ring
        rw [this, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 4)]
        linarith
      by_cases hb_int : b = intPt n
      · subst hb_int
        refine ⟨p₁, hp₁_inj, fun t ↦ ⟨?_, fun _ ↦ rfl, fun _ ↦ ⟨n, haC, hp₁_z t⟩⟩⟩
        change (Real.cos ((1 - (t : ℝ)) * θ + (t : ℝ) * 0) - 1) / 4 ≤ 0
        linarith [Real.cos_le_one ((1 - (t : ℝ)) * θ + (t : ℝ) * 0)]
      · let p₂ : Path (intPt n) b := lineSeg ⟨rfl, rfl⟩ hb
        have hp₂_inj : Function.Injective p₂ := lineSeg_injective ⟨rfl, rfl⟩ hb (Ne.symm hb_int)
        refine ⟨p₁.trans p₂,
          pathTrans_injective p₁ p₂ hp₁_inj hp₂_inj (fun s t hst ↦ ?_), fun t ↦ ?_⟩
        · have hs1 : s = 1 := by
            by_contra hne
            have hlt : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 (fun h ↦ hne (Subtype.ext h))
            have hy1 := hp₁_y s hlt
            have hy2 : (p₂ t).val.2.1 = 0 := rfl
            rw [hst] at hy1; linarith
          subst hs1
          have ht0 : t = 0 := hp₂_inj (by rw [← hst, p₁.target, p₂.source])
          exact ⟨rfl, ht0⟩
        · by_cases hle : (t : ℝ) ≤ 1 / 2
          · simp only [Path.trans_apply, hle, ↓reduceDIte]
            refine ⟨?_, fun _ ↦ rfl, fun _ ↦ ⟨n, haC, hp₁_z _⟩⟩
            change (Real.cos _ - 1) / 4 ≤ 0
            linarith [Real.cos_le_one ((1 - 2 * (t : ℝ)) * θ + (2 * (t : ℝ)) * 0)]
          · simp only [Path.trans_apply, hle, ↓reduceDIte]
            exact ⟨le_rfl, fun _ ↦ rfl, fun h ↦ (lt_irrefl _ h).elim⟩

/-- Path from any point `a ∈ H \ {origin}` to any point `b ∈ G_∞` via `origin`. -/
private theorem exists_inj_path_H_to_G {a b : CircleLineHalfPlane}
    (haH : 0 ≤ a.val.2.1 ∧ a.val.2.2 = 0) (ha0 : a ≠ origin)
    (hbG : (b.val.1 = 0 ∧ b.val.2.1 = 0) ∨
      (b.val.1 = 0 ∧ ∃ n : ℤ, (b.val.2.1 + 1 / 4) ^ 2 + (b.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2)) :
    ∃ p : Path a b, Function.Injective p := by
  by_cases hb0 : b = origin
  · subst hb0
    exact ⟨halfPlaneSeg haH ⟨le_rfl, rfl⟩, halfPlaneSeg_injective haH ⟨le_rfl, rfl⟩ ha0⟩
  · obtain ⟨q, hq_inj, hq_y⟩ := exists_inj_path_to_line hbG ⟨rfl, rfl⟩ hb0
    let p₁ : Path a origin := halfPlaneSeg haH ⟨le_rfl, rfl⟩
    let p₂ : Path origin b := q.symm
    have hp₁_inj : Function.Injective p₁ := halfPlaneSeg_injective haH ⟨le_rfl, rfl⟩ ha0
    have hp₂_inj : Function.Injective p₂ := fun s t hst ↦
      unitInterval.symm_bijective.injective (hq_inj hst)
    refine ⟨p₁.trans p₂, pathTrans_injective p₁ p₂ hp₁_inj hp₂_inj fun s t hst ↦ ?_⟩
    -- At `p₁ s = p₂ t`: `p₁ s ∈ H` (`y ≥ 0, z = 0`) and `p₂ t ∈ G_∞` (`y ≤ 0`, `y = 0 ⇒ x = 0`).
    have h1y : 0 ≤ (p₁ s).val.2.1 :=
      add_nonneg (mul_nonneg (sub_nonneg.mpr s.property.2) haH.1)
        (mul_nonneg s.property.1 le_rfl)
    have h2y := hq_y (unitInterval.symm t)
    have hy0 : (p₁ s).val.2.1 = 0 := le_antisymm (hst ▸ h2y.1) h1y
    have hx0 : (p₁ s).val.1 = 0 := hst ▸ h2y.2.1 (hst ▸ hy0)
    have hz0 : (p₁ s).val.2.2 = 0 := rfl
    have hEq0 : p₁ s = origin := Subtype.ext (Prod.ext hx0 (Prod.ext hy0 hz0))
    have hs1 : s = 1 := hp₁_inj (hEq0.trans p₁.target.symm)
    have ht0 : t = 0 := hp₂_inj (by rw [← hst, hEq0, p₂.source])
    exact ⟨hs1, ht0⟩

/-- Any two distinct points of `CircleLineHalfPlane` are joined by an injective path. -/
theorem exists_inj_path (a b : CircleLineHalfPlane) (hab : a ≠ b) :
    ∃ p : Path a b, Function.Injective p := by
  rcases a.property with haH | haG <;> rcases b.property with hbH | hbG
  · exact ⟨halfPlaneSeg haH hbH, halfPlaneSeg_injective haH hbH hab⟩
  · by_cases ha0 : a = origin
    · subst ha0
      obtain ⟨q, hq_inj, _⟩ := exists_inj_path_to_line hbG ⟨rfl, rfl⟩ hab.symm
      exact ⟨q.symm, fun s t hst ↦ unitInterval.symm_bijective.injective (hq_inj hst)⟩
    · exact exists_inj_path_H_to_G haH ha0 hbG
  · by_cases hb0 : b = origin
    · subst hb0
      obtain ⟨q, hq_inj, _⟩ := exists_inj_path_to_line haG ⟨rfl, rfl⟩ hab
      exact ⟨q, hq_inj⟩
    · obtain ⟨q, hq_inj⟩ := exists_inj_path_H_to_G hbH hb0 haG
      exact ⟨q.symm, fun s t hst ↦ unitInterval.symm_bijective.injective (hq_inj hst)⟩
  · -- Both `a, b ∈ G_∞`.
    rcases hbG with hbL | ⟨hbx, m, hbC⟩
    · obtain ⟨q, hq_inj, _⟩ := exists_inj_path_to_line haG hbL hab
      exact ⟨q, hq_inj⟩
    · rcases haG with haL | ⟨hax, n, haC⟩
      · obtain ⟨q, hq_inj, _⟩ :=
          exists_inj_path_to_line (Or.inr ⟨hbx, m, hbC⟩) haL hab.symm
        exact ⟨q.symm, fun s t hst ↦ unitInterval.symm_bijective.injective (hq_inj hst)⟩
      · -- `a ∈ C_n`, `b ∈ C_m`.
        by_cases hnm : n = m
        · subst hnm
          obtain ⟨θ₁, hθ₁, rfl⟩ := exists_angle_of_circle hax haC
          obtain ⟨θ₂, hθ₂, rfl⟩ := exists_angle_of_circle hbx hbC
          have hne : θ₁ ≠ θ₂ := fun h ↦ hab (congrArg (circleParam n) h)
          exact ⟨circleArc n θ₁ θ₂, circleArc_injective n hθ₁ hθ₂ hne⟩
        · by_cases hb_int : b = intPt m
          · subst hb_int
            obtain ⟨q, hq_inj, _⟩ :=
              exists_inj_path_to_line (Or.inr ⟨hax, n, haC⟩) ⟨rfl, rfl⟩ hab
            exact ⟨q, hq_inj⟩
          · -- Concatenate `a → intPt m` (in `C_n ∪ L`) with `intPt m → b` (in `C_m`).
            obtain ⟨p₁, hp₁_inj, hp₁_y⟩ :=
              exists_inj_path_to_line (b := intPt m) (Or.inr ⟨hax, n, haC⟩) ⟨rfl, rfl⟩
                (by
                  intro h
                  have hzm : a.val.2.2 = (m : ℝ) :=
                    congrArg (fun q : CircleLineHalfPlane ↦ q.val.2.2) h
                  have hdist : |a.val.2.2 - (n : ℝ)| ≤ 1 / 4 :=
                    abs_le.mpr ⟨by nlinarith [sq_nonneg (a.val.2.1 + 1 / 4), haC],
                      by nlinarith [sq_nonneg (a.val.2.1 + 1 / 4), haC]⟩
                  rw [hzm] at hdist
                  have hmn_ge : (1 : ℝ) ≤ |(m : ℝ) - (n : ℝ)| := by
                    rcases lt_or_gt_of_ne hnm with hlt | hgt
                    · have : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hlt
                      rw [abs_of_pos (by linarith)]; linarith
                    · have : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hgt
                      rw [abs_of_neg (by linarith)]; linarith
                  linarith)
            obtain ⟨θ, hθ, rfl⟩ := exists_angle_of_circle hbx hbC
            have hθpos : 0 < θ :=
              lt_of_le_of_ne hθ.1 (fun h ↦ hb_int (by rw [← h, circleParam_zero]))
            let p₂ : Path (intPt m) (circleParam m θ) :=
              (circleArc m 0 θ).cast (circleParam_zero m).symm rfl
            have hp₂_inj : Function.Injective p₂ :=
              circleArc_injective m ⟨le_rfl, by positivity⟩ hθ hθpos.ne
            refine ⟨p₁.trans p₂, pathTrans_injective p₁ p₂ hp₁_inj hp₂_inj fun s t hst ↦ ?_⟩
            -- If `t > 0`, then `p₂ t ∈ C_m \ {intPt m}` has `y < 0` and `|z - m| ≤ 1/4`.
            -- Meanwhile `p₁ s` lies in `C_n ∪ L`: if `y < 0`, it must lie in `C_n`,
            -- where `|z - n| ≤ 1/4`, impossible since `|m - n| ≥ 1`!
            have ht0 : t = 0 := by
              by_contra htne
              have htpos : 0 < (t : ℝ) :=
                lt_of_le_of_ne t.property.1 (fun h ↦ htne (Subtype.ext h.symm))
              have hy_neg : (p₂ t).val.2.1 < 0 := by
                have hmem : (1 - (t : ℝ)) * 0 + (t : ℝ) * θ ∈ Ioo 0 (2 * Real.pi) := by
                  simp only [mul_zero, zero_add]
                  exact ⟨mul_pos htpos hθpos, by nlinarith [t.property.2, hθ.2]⟩
                exact circleParam_y_neg m hmem
              obtain ⟨k, hkC, hkz⟩ := (hp₁_y s).2.2 (hst.symm ▸ hy_neg)
              have hkn : k = n := by
                by_contra hne
                have h1 : |a.val.2.2 - (n : ℝ)| ≤ 1 / 4 :=
                  abs_le.mpr ⟨by nlinarith [sq_nonneg (a.val.2.1 + 1 / 4), haC],
                    by nlinarith [sq_nonneg (a.val.2.1 + 1 / 4), haC]⟩
                have h2 : |a.val.2.2 - (k : ℝ)| ≤ 1 / 4 :=
                  abs_le.mpr ⟨by nlinarith [sq_nonneg (a.val.2.1 + 1 / 4), hkC],
                    by nlinarith [sq_nonneg (a.val.2.1 + 1 / 4), hkC]⟩
                have hkn_ge : (1 : ℝ) ≤ |(k : ℝ) - (n : ℝ)| := by
                  rcases lt_or_gt_of_ne hne with hlt | hgt
                  · have : (k : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hlt
                    rw [abs_of_neg (by linarith)]; linarith
                  · have : (n : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hgt
                    rw [abs_of_pos (by linarith)]; linarith
                have htri : |(k : ℝ) - (n : ℝ)| ≤
                    |a.val.2.2 - (k : ℝ)| + |a.val.2.2 - (n : ℝ)| := by
                  have : (k : ℝ) - (n : ℝ) =
                      (a.val.2.2 - (n : ℝ)) - (a.val.2.2 - (k : ℝ)) := by ring
                  rw [this]
                  linarith [abs_sub (a.val.2.2 - (n : ℝ)) (a.val.2.2 - (k : ℝ))]
                linarith
              rw [hkn] at hkz
              have hmz : |(p₂ t).val.2.2 - (m : ℝ)| ≤ 1 / 4 := by
                change |((m : ℝ) + Real.sin ((1 - (t : ℝ)) * 0 + (t : ℝ) * θ) / 4) -
                  (m : ℝ)| ≤ 1 / 4
                have hsin := Real.abs_sin_le_one ((1 - (t : ℝ)) * 0 + (t : ℝ) * θ)
                have : ((m : ℝ) + Real.sin ((1 - (t : ℝ)) * 0 + (t : ℝ) * θ) / 4) - (m : ℝ) =
                    Real.sin ((1 - (t : ℝ)) * 0 + (t : ℝ) * θ) / 4 := by ring
                rw [this, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 4)]
                linarith
              rw [hst] at hkz
              have hmn_ge : (1 : ℝ) ≤ |(m : ℝ) - (n : ℝ)| := by
                rcases lt_or_gt_of_ne hnm with hlt | hgt
                · have : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hlt
                  rw [abs_of_pos (by linarith)]; linarith
                · have : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hgt
                  rw [abs_of_neg (by linarith)]; linarith
              have htri : |(m : ℝ) - (n : ℝ)| ≤
                  |(p₂ t).val.2.2 - (m : ℝ)| + |(p₂ t).val.2.2 - (n : ℝ)| := by
                have : (m : ℝ) - (n : ℝ) =
                    ((p₂ t).val.2.2 - (n : ℝ)) - ((p₂ t).val.2.2 - (m : ℝ)) := by ring
                rw [this]
                linarith [abs_sub ((p₂ t).val.2.2 - (n : ℝ)) ((p₂ t).val.2.2 - (m : ℝ))]
              linarith
            subst ht0
            exact ⟨hp₁_inj (by rw [hst, p₂.source, p₁.target]), rfl⟩

/-! ### Circle inclusions and projections for `¬FinitelyGeneratedHomologySpace` -/

/-- Inclusion of `Circle` onto the `n`-th circle `C_n` of `CircleLineHalfPlane`. -/
def circleIncl (n : ℤ) : C(Circle, CircleLineHalfPlane) where
  toFun w := ⟨(0, ((w : ℂ).re - 1) / 4, (n : ℝ) + (w : ℂ).im / 4),
    Or.inr (Or.inr ⟨rfl, n, by
      have h := Circle.normSq_coe w
      rw [Complex.normSq_apply] at h
      nlinarith⟩)⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.prodMk continuous_const
      (Continuous.prodMk
        (((Complex.continuous_re.comp continuous_subtypeVal).sub continuous_const).div_const 4)
        (continuous_const.add ((Complex.continuous_im.comp continuous_subtypeVal).div_const 4)))) _

/-- Construct a point of `Circle` from a unit-norm complex number. -/
def mkCircle (z : ℂ) (hz : ‖z‖ = 1) : Circle :=
  ⟨z, mem_sphere_zero_iff_norm.mpr hz⟩

/-- Underlying map collapsing everything outside `C_n` to `1 : Circle`. -/
def circleProjFun (n : ℤ) (p : CircleLineHalfPlane) : Circle :=
  if h : p.val.1 = 0 ∧ (p.val.2.1 + 1 / 4) ^ 2 + (p.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2 then
    mkCircle ⟨4 * p.val.2.1 + 1, 4 * (p.val.2.2 - (n : ℝ))⟩ (by
      rw [Complex.norm_def, Complex.normSq_apply]
      have : (4 * p.val.2.1 + 1) * (4 * p.val.2.1 + 1) +
          (4 * (p.val.2.2 - (n : ℝ))) * (4 * (p.val.2.2 - (n : ℝ))) = 1 := by nlinarith [h.2]
      simp [this])
  else 1

theorem circleProjFun_coe_of_mem (n : ℤ) {p : CircleLineHalfPlane}
    (h : p.val.1 = 0 ∧ (p.val.2.1 + 1 / 4) ^ 2 + (p.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2) :
    (circleProjFun n p : ℂ) = ⟨4 * p.val.2.1 + 1, 4 * (p.val.2.2 - (n : ℝ))⟩ := by
  unfold circleProjFun
  rw [dite_eq_left_of_eq_true (eq_true h)]
  rfl

theorem circleProjFun_of_notMem (n : ℤ) {p : CircleLineHalfPlane}
    (h : ¬(p.val.1 = 0 ∧ (p.val.2.1 + 1 / 4) ^ 2 + (p.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2)) :
    circleProjFun n p = 1 := by
  unfold circleProjFun
  rw [dite_eq_right_of_eq_false (eq_false h)]

theorem circleProjFun_eq_one_of_nonneg (n : ℤ) {p : CircleLineHalfPlane}
    (hy : 0 ≤ p.val.2.1) : circleProjFun n p = 1 := by
  by_cases h : p.val.1 = 0 ∧ (p.val.2.1 + 1 / 4) ^ 2 + (p.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2
  · have hy0 : p.val.2.1 = 0 := by nlinarith [sq_nonneg (p.val.2.2 - (n : ℝ)), h.2]
    have hz0 : p.val.2.2 = (n : ℝ) := by
      rw [hy0] at h; nlinarith [sq_nonneg (p.val.2.2 - (n : ℝ)), h.2]
    apply Subtype.ext
    rw [circleProjFun_coe_of_mem n h]
    apply Complex.ext <;> simp [hy0, hz0]
  · exact circleProjFun_of_notMem n h

theorem circleProjFun_eq_one_of_far (n : ℤ) {p : CircleLineHalfPlane}
    (hfar : p.val.2.2 ≤ (n : ℝ) - 1 / 2 ∨ (n : ℝ) + 1 / 2 ≤ p.val.2.2) :
    circleProjFun n p = 1 := by
  refine circleProjFun_of_notMem n ?_
  rintro ⟨_, hC⟩
  rcases hfar with hle | hge
  · nlinarith [sq_nonneg (p.val.2.1 + 1 / 4)]
  · nlinarith [sq_nonneg (p.val.2.1 + 1 / 4)]

/-- Continuous projection `CircleLineHalfPlane → Circle` collapsing everything outside `C_n`
to `1`. -/
def circleProj (n : ℤ) : C(CircleLineHalfPlane, Circle) where
  toFun := circleProjFun n
  continuous_toFun := by
    let F₁ : Set CircleLineHalfPlane :=
      {p | p.val.1 = 0 ∧ (p.val.2.1 + 1 / 4) ^ 2 + (p.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2}
    let F₂ : Set CircleLineHalfPlane :=
      {p | 0 ≤ p.val.2.1 ∨ p.val.2.2 ≤ (n : ℝ) - 1 / 2 ∨ (n : ℝ) + 1 / 2 ≤ p.val.2.2}
    have hF₁ : IsClosed F₁ :=
      (isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
        (isClosed_eq
          ((((continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)).add
            continuous_const).pow 2).add
            (((continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)).sub
              continuous_const).pow 2))
          continuous_const)
    have hF₂ : IsClosed F₂ :=
      (isClosed_le continuous_const
        (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal))).union
        ((isClosed_le (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))
          continuous_const).union
          (isClosed_le continuous_const
            (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))))
    have hcov : F₁ ∪ F₂ = univ := by
      ext p
      simp only [F₁, F₂, mem_union, Set.mem_ofPred_eq, mem_univ, iff_true]
      rcases p.property with ⟨hy, _⟩ | ⟨_, hy⟩ | ⟨hx, m, hC⟩
      · exact Or.inr (Or.inl hy)
      · exact Or.inr (Or.inl (by linarith))
      · by_cases hmn : m = n
        · subst hmn; exact Or.inl ⟨hx, hC⟩
        · right; right
          have hdist : (p.val.2.2 - (m : ℝ)) ^ 2 ≤ (1 / 4) ^ 2 := by
            nlinarith [sq_nonneg (p.val.2.1 + 1 / 4)]
          rcases lt_or_gt_of_ne hmn with hlt | hgt
          · have : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hlt
            left; nlinarith
          · have : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hgt
            right; nlinarith
    rw [← continuousOn_univ, ← hcov]
    refine ContinuousOn.union_of_isClosed ?_ ?_ hF₁ hF₂
    · have hcontC : Continuous (fun p : CircleLineHalfPlane ↦
          (⟨4 * p.val.2.1 + 1, 4 * (p.val.2.2 - (n : ℝ))⟩ : ℂ)) :=
        Complex.equivRealProdCLM.symm.continuous.comp (Continuous.prodMk
          ((continuous_const.mul
            (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal))).add continuous_const)
          (continuous_const.mul
            ((continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)).sub
              continuous_const)))
      have hcontF₁ : ContinuousOn (fun p : CircleLineHalfPlane ↦ (circleProjFun n p : ℂ)) F₁ :=
        hcontC.continuousOn.congr fun p hp ↦ circleProjFun_coe_of_mem n hp
      exact continuousOn_iff_continuous_domRestrict.mpr
        (Continuous.subtype_mk (continuousOn_iff_continuous_domRestrict.mp hcontF₁) _)
    · exact (continuousOn_const (c := (1 : Circle))).congr fun p hp ↦ by
        rcases hp with hy | hfar
        · exact circleProjFun_eq_one_of_nonneg n hy
        · exact circleProjFun_eq_one_of_far n hfar

end CircleLineHalfPlane

/-! ### The space `Y_D(G_∞)` (`circle-line-half-plane-cluster-sequence`) -/

/-- `ClusterData` for `Y_D(G_∞)`: cofinite cluster on `D = {(0, n + 2, 0)}`, no absorbing point. -/
def clusterData : ClusterData CircleLineHalfPlane where
  d := CircleLineHalfPlane.dPt
  z := CircleLineHalfPlane.zPt
  B := ∅
  hdSep := CircleLineHalfPlane.hdSep
  hzSep := CircleLineHalfPlane.hzSep
  hBClosed := isClosed_empty
  hzNotMemB := notMem_empty _
  hBSep := fun _ _ h ↦ h.elim
  hdNotIsolated := CircleLineHalfPlane.hdNotIsolated

/-- The space `Y_D(G_∞)`. -/
abbrev Space : Type := ClusterSpace clusterData

namespace Space

/-- `Y_D(G_∞)` is nonempty. -/
instance instNonempty : Nonempty Space := ⟨ClusterSpace.mk CircleLineHalfPlane.origin⟩

/-- `Y_D(G_∞)` is connected by embedded arcs. -/
theorem embeddedArcConnected : EmbeddedArcs.Connected Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : x.val ≠ y.val := fun h ↦ hxy (ClusterSpace.ext h)
  obtain ⟨p, hinj⟩ := CircleLineHalfPlane.exists_inj_path x.val y.val hne
  refine ⟨p.map ClusterSpace.continuous_mk,
    ClusterSpace.isEmbedding_of_path p hinj (fun _ ↦ by
      change (range p ∩ ∅).Finite; simp)⟩

/-- `Y_D(G_∞)` is semiregular. -/
theorem semiregularSpace : SemiregularSpace Space :=
  ClusterSpace.semiregularSpace clusterData (Or.inl rfl) (Or.inl rfl)

/-- `Y_D(G_∞)` is not weak Hausdorff. -/
theorem not_weakHausdorffSpace : ¬WeakHausdorffSpace Space :=
  ClusterSpace.not_weakHausdorffSpace clusterData

/-- `Y_D(G_∞)` is not k₂-Hausdorff. -/
theorem not_kTwoHausdorff : ¬CompactTests.KTwoHausdorff Space :=
  ClusterSpace.not_kTwoHausdorff clusterData

/-- `Y_D(G_∞)` is not locally Hausdorff. -/
theorem not_locallyHausdorffSpace : ¬LocallyHausdorffSpace Space :=
  ClusterSpace.not_locallyHausdorffSpace clusterData

/-- `Y_D(G_∞)` is not sober. -/
theorem not_soberSpace : ¬SoberSpace Space :=
  ClusterSpace.not_soberSpace clusterData

/-- `Y_D(G_∞)` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace Space :=
  ClusterSpace.not_homogeneousSpace clusterData (g := CircleLineHalfPlane.lineOne)
    (by
      rintro ⟨n, hn⟩
      have hy : ((n : ℝ) + 2) = 0 := congrArg (fun p : CircleLineHalfPlane ↦ p.val.2.1) hn
      linarith [Nat.cast_nonneg (α := ℝ) n])
    (by
      intro h
      have hy : (0 : ℝ) = 1 := congrArg (fun p : CircleLineHalfPlane ↦ p.val.2.1) h
      norm_num at hy)

/-- `Y_D(G_∞)` does not have finitely generated homology. -/
theorem not_finitelyGeneratedHomologySpace : ¬FinitelyGeneratedHomologySpace Space := by
  let j : ℤ → C(Circle, Space) := fun n ↦
    ⟨ClusterSpace.mk ∘ CircleLineHalfPlane.circleIncl n,
      ClusterSpace.continuous_mk.comp (CircleLineHalfPlane.circleIncl n).continuous⟩
  let p : ℤ → C(Space, Circle) := fun n ↦
    ⟨fun x ↦ CircleLineHalfPlane.circleProj n x.val, by
      rw [continuous_def]
      intro V hV
      rw [ClusterSpace.isOpen_iff]
      have hpre : ClusterSpace.mk (data := clusterData) ⁻¹'
          ((fun x : Space ↦ CircleLineHalfPlane.circleProj n x.val) ⁻¹' V) =
          CircleLineHalfPlane.circleProj n ⁻¹' V := rfl
      rw [hpre]
      refine ⟨hV.preimage (CircleLineHalfPlane.circleProj n).continuous, ?_,
        fun _ ↦ by change ((∅ : Set CircleLineHalfPlane) \ _).Finite; simp⟩
      rintro ⟨x, hxV, ⟨k, rfl⟩⟩
      have h1V : (1 : Circle) ∈ V := by
        have : CircleLineHalfPlane.circleProj n (clusterData.d k) = 1 :=
          CircleLineHalfPlane.circleProjFun_eq_one_of_nonneg n (by
            dsimp [clusterData, CircleLineHalfPlane.dPt]; positivity)
        rwa [← this]
      have hsub : range clusterData.d \ (CircleLineHalfPlane.circleProj n ⁻¹' V) = ∅ := by
        ext u
        simp only [Set.mem_sdiff, mem_preimage, mem_empty_iff_false, iff_false, not_and, not_not]
        rintro ⟨m, rfl⟩
        have : CircleLineHalfPlane.circleProj n (clusterData.d m) = 1 :=
          CircleLineHalfPlane.circleProjFun_eq_one_of_nonneg n (by
            dsimp [clusterData, CircleLineHalfPlane.dPt]; positivity)
        rwa [this]
      rw [hsub]; exact finite_empty⟩
  refine not_finitelyGeneratedHomology_of_circle_family j p ?_ ?_
  · intro n
    ext w
    change (CircleLineHalfPlane.circleProjFun n (CircleLineHalfPlane.circleIncl n w) : ℂ) = (w : ℂ)
    have hC : (CircleLineHalfPlane.circleIncl n w).val.1 = 0 ∧
        ((CircleLineHalfPlane.circleIncl n w).val.2.1 + 1 / 4) ^ 2 +
          ((CircleLineHalfPlane.circleIncl n w).val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2 := by
      refine ⟨rfl, ?_⟩
      have h := Circle.normSq_coe w
      rw [Complex.normSq_apply] at h
      dsimp [CircleLineHalfPlane.circleIncl]
      nlinarith
    rw [CircleLineHalfPlane.circleProjFun_coe_of_mem n hC]
    apply Complex.ext <;> dsimp [CircleLineHalfPlane.circleIncl] <;> ring
  · intro m n hmn
    refine ⟨1, ?_⟩
    ext w
    change (CircleLineHalfPlane.circleProjFun n (CircleLineHalfPlane.circleIncl m w) : ℂ) = 1
    have hfar : (CircleLineHalfPlane.circleIncl m w).val.2.2 ≤ (n : ℝ) - 1 / 2 ∨
        (n : ℝ) + 1 / 2 ≤ (CircleLineHalfPlane.circleIncl m w).val.2.2 := by
      have him : |(w : ℂ).im| ≤ 1 := by
        have h := Circle.normSq_coe w
        rw [Complex.normSq_apply] at h
        exact abs_le.mpr ⟨by nlinarith [sq_nonneg (w : ℂ).re], by nlinarith [sq_nonneg (w : ℂ).re]⟩
      dsimp [CircleLineHalfPlane.circleIncl]
      rcases lt_or_gt_of_ne hmn with hlt | hgt
      · have : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hlt
        left; linarith [(abs_le.mp him).2]
      · have : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hgt
        right; linarith [(abs_le.mp him).1]
    rw [CircleLineHalfPlane.circleProjFun_eq_one_of_far n hfar]
    rfl

end Space

end TopologyByExample.CircleLineHalfPlaneCluster

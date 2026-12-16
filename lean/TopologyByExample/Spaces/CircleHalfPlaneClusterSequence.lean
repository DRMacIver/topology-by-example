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
# Circle wedge half-plane with a cofinite-cluster sequence (`Y_D(S¹)`)

Let `E = S¹ ∪ H ⊆ ℝ × ℝ`, where `H = {(x, y) | y ≥ 0}` is the closed upper half-plane and
`S¹ = {(x, y) | x² + (y + 1)² = 1}` is the unit circle tangent to `H` at the origin `(0, 0)`.
The space `Y_D(S¹)` equips `E` with the cofinite-cluster topology on the closed discrete sequence
`D = {(0, n + 2) | n : ℕ}`: a metric-open set is open iff whenever it meets `D` it contains all
but finitely many points of `D`.

This module also provides the shared geometric constructions (`CircleHalfPlane`, injective paths,
circle inclusion and retraction) reused by `Y_{D,z}(S¹)`.

## Main definitions

* `TopologyByExample.CircleHalfPlaneCluster.CircleHalfPlane`: the metric wedge `S¹ ∪ H ⊆ ℝ²`.
* `TopologyByExample.CircleHalfPlaneCluster.clusterData`: `ClusterData` for `Y_D(S¹)`.
* `TopologyByExample.CircleHalfPlaneCluster.Space`: the space `Y_D(S¹)`.

## Main statements

* `Space.instNonempty`, `Space.embeddedArcConnected`, `Space.semiregularSpace`,
  `Space.not_weakHausdorffSpace`, `Space.not_kTwoHausdorff`,
  `Space.not_locallyHausdorffSpace`, `Space.not_soberSpace`,
  `Space.not_firstCountableTopology`, `Space.not_homogeneousSpace`,
  `Space.not_trivialFirstHomologySpace`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Metric
open TopologyByExample.ClusterSequence

namespace TopologyByExample.CircleHalfPlaneCluster

/-- The metric wedge `S¹ ∪ H` embedded in `ℝ × ℝ`, where `H = {y ≥ 0}` and
`S¹ = {x² + (y + 1)² = 1}` meet at `(0, 0)`. -/
abbrev CircleHalfPlane : Type :=
  {p : ℝ × ℝ // 0 ≤ p.2 ∨ p.1 ^ 2 + (p.2 + 1) ^ 2 = 1}

namespace CircleHalfPlane

/-- The wedge point `(0, 0)`. -/
def origin : CircleHalfPlane := ⟨(0, 0), Or.inl le_rfl⟩

/-- The south pole `(0, -2)` on the circle. -/
def southPole : CircleHalfPlane := ⟨(0, -2), Or.inr (by norm_num)⟩

/-- The `n`-th point `(0, n + 2)` of the cluster sequence `D` in the upper half-plane. -/
def dPt (n : ℕ) : CircleHalfPlane := ⟨(0, (n : ℝ) + 2), Or.inl (by positivity)⟩

/-- The point `z = (3/2, 1)` in the upper half-plane. -/
def zPt : CircleHalfPlane := ⟨(3 / 2, 1), Or.inl (by norm_num)⟩

/-- Every point of `S¹` has `y ≤ 0`. -/
theorem y_le_zero_of_circle {p : ℝ × ℝ} (h : p.1 ^ 2 + (p.2 + 1) ^ 2 = 1) : p.2 ≤ 0 := by
  have h1 : (p.2 + 1) ^ 2 ≤ 1 := by nlinarith [sq_nonneg p.1]
  nlinarith

/-- A point on both `H` and `S¹` is the origin `(0, 0)`. -/
theorem eq_origin_of_halfPlane_and_circle {p : CircleHalfPlane}
    (hH : 0 ≤ p.val.2) (hC : p.val.1 ^ 2 + (p.val.2 + 1) ^ 2 = 1) : p = origin := by
  ext
  · have hy : p.val.2 = 0 := le_antisymm (y_le_zero_of_circle hC) hH
    rw [hy] at hC
    dsimp [origin]
    nlinarith [sq_nonneg p.val.1]
  · exact le_antisymm (y_le_zero_of_circle hC) hH

/-- Distinct points of `dPt` are at distance at least `1`. -/
theorem hdSep (m n : ℕ) (hne : m ≠ n) : 1 ≤ dist (dPt m) (dPt n) := by
  change 1 ≤ dist ((0 : ℝ), (m : ℝ) + 2) ((0 : ℝ), (n : ℝ) + 2)
  rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg, Real.dist_eq]
  have hdiff : |(m : ℝ) - (n : ℝ)| ≥ 1 := by
    rcases lt_or_gt_of_ne hne with h | h
    · have : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast h
      rw [abs_of_neg (by linarith)]; linarith
    · have : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast h
      rw [abs_of_pos (by linarith)]; linarith
  have : ((m : ℝ) + 2) - ((n : ℝ) + 2) = (m : ℝ) - (n : ℝ) := by ring
  rw [this]; exact hdiff

/-- `zPt` is at distance at least `1` from every `dPt n`. -/
theorem hzSep (n : ℕ) : 1 ≤ dist zPt (dPt n) := by
  change 1 ≤ dist ((3 / 2 : ℝ), (1 : ℝ)) ((0 : ℝ), (n : ℝ) + 2)
  rw [Prod.dist_eq]
  refine le_trans ?_ (le_max_left _ _)
  rw [Real.dist_eq]
  norm_num

/-- No point `dPt n` is isolated in `CircleHalfPlane`. -/
theorem hdNotIsolated (n : ℕ) (r : ℝ) (hr : 0 < r) :
    ∃ y ∈ Metric.ball (dPt n) r, y ≠ dPt n := by
  let y : CircleHalfPlane := ⟨(r / 2, (n : ℝ) + 2), Or.inl (by positivity)⟩
  refine ⟨y, ?_, ?_⟩
  · rw [Metric.mem_ball]
    change dist ((r / 2 : ℝ), (n : ℝ) + 2) ((0 : ℝ), (n : ℝ) + 2) < r
    rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq]
    rw [sub_zero, abs_of_pos (by linarith)]
    linarith
  · intro h
    have hx : r / 2 = 0 := congrArg (fun p : CircleHalfPlane ↦ p.val.1) h
    linarith

/-! ### Injective paths in `CircleHalfPlane` -/

/-- Straight line segment between two points of the upper half-plane. -/
def halfPlaneSeg {a b : CircleHalfPlane} (ha : 0 ≤ a.val.2) (hb : 0 ≤ b.val.2) :
    Path a b where
  toFun t :=
    ⟨((1 - (t : ℝ)) * a.val.1 + (t : ℝ) * b.val.1,
      (1 - (t : ℝ)) * a.val.2 + (t : ℝ) * b.val.2),
      Or.inl (add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) ha)
        (mul_nonneg t.property.1 hb))⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _
    · fun_prop
    · fun_prop
  source' := by ext <;> simp
  target' := by ext <;> simp

theorem halfPlaneSeg_injective {a b : CircleHalfPlane} (ha : 0 ≤ a.val.2) (hb : 0 ≤ b.val.2)
    (hab : a ≠ b) : Function.Injective (halfPlaneSeg ha hb) := by
  intro s t hst
  have hx : (1 - (s : ℝ)) * a.val.1 + (s : ℝ) * b.val.1 =
      (1 - (t : ℝ)) * a.val.1 + (t : ℝ) * b.val.1 :=
    congrArg (fun p : CircleHalfPlane ↦ p.val.1) hst
  have hy : (1 - (s : ℝ)) * a.val.2 + (s : ℝ) * b.val.2 =
      (1 - (t : ℝ)) * a.val.2 + (t : ℝ) * b.val.2 :=
    congrArg (fun p : CircleHalfPlane ↦ p.val.2) hst
  have hdiff : ((s : ℝ) - (t : ℝ)) * (b.val.1 - a.val.1) = 0 ∧
      ((s : ℝ) - (t : ℝ)) * (b.val.2 - a.val.2) = 0 := ⟨by linarith, by linarith⟩
  ext
  by_contra hne
  have h1 : b.val.1 = a.val.1 := by
    have := mul_eq_zero.mp hdiff.1
    rcases this with h | h
    · exact (hne (sub_eq_zero.mp h)).elim
    · linarith
  have h2 : b.val.2 = a.val.2 := by
    have := mul_eq_zero.mp hdiff.2
    rcases this with h | h
    · exact (hne (sub_eq_zero.mp h)).elim
    · linarith
  exact hab (Subtype.ext (Prod.ext h1.symm h2.symm))

/-- A straight segment in `H` passing through `zPt = (3/2, 1)` meets `{y = 0}` in at most
one point. -/
theorem halfPlaneSeg_inter_y_zero_subsingleton {a b : CircleHalfPlane}
    (ha : 0 ≤ a.val.2) (hb : 0 ≤ b.val.2)
    (hz : zPt ∈ range (halfPlaneSeg ha hb)) :
    (range (halfPlaneSeg ha hb) ∩ {p : CircleHalfPlane | p.val.2 = 0}).Subsingleton := by
  obtain ⟨t₀, ht₀⟩ := hz
  have hy0 : (1 - (t₀ : ℝ)) * a.val.2 + (t₀ : ℝ) * b.val.2 = 1 :=
    congrArg (fun p : CircleHalfPlane ↦ p.val.2) ht₀
  have hnotBoth : ¬(a.val.2 = 0 ∧ b.val.2 = 0) := by
    rintro ⟨ha0, hb0⟩
    rw [ha0, hb0] at hy0
    norm_num at hy0
  rintro _ ⟨⟨s, rfl⟩, hs0⟩ _ ⟨⟨t, rfl⟩, ht0⟩
  have hsy : (1 - (s : ℝ)) * a.val.2 + (s : ℝ) * b.val.2 = 0 := hs0
  have hty : (1 - (t : ℝ)) * a.val.2 + (t : ℝ) * b.val.2 = 0 := ht0
  have hmul : ((s : ℝ) - (t : ℝ)) * (b.val.2 - a.val.2) = 0 := by linarith
  have hba : b.val.2 ≠ a.val.2 := by
    intro heq
    rw [heq] at hsy
    have ha0 : a.val.2 = 0 := by linarith
    exact hnotBoth ⟨ha0, heq.trans ha0⟩
  have hst : (s : ℝ) = (t : ℝ) := by
    rcases mul_eq_zero.mp hmul with h | h
    · exact sub_eq_zero.mp h
    · exact (hba (sub_eq_zero.mp h)).elim
  exact congrArg (halfPlaneSeg ha hb) (Subtype.ext hst)

/-- Parametrisation of the circle `S¹` by angle `θ ↦ (sin θ, cos θ - 1)`. -/
def circleParam (θ : ℝ) : CircleHalfPlane :=
  ⟨(Real.sin θ, Real.cos θ - 1), Or.inr (by
    have h := Real.sin_sq_add_cos_sq θ
    linarith)⟩

theorem continuous_circleParam : Continuous circleParam := by
  refine Continuous.subtype_mk (Continuous.prodMk Real.continuous_sin ?_) _
  exact Real.continuous_cos.sub continuous_const

/-- `circleParam` is injective on `[0, 2π)`. -/
theorem circleParam_injOn : InjOn circleParam (Ico 0 (2 * Real.pi)) := by
  intro θ₁ h₁ θ₂ h₂ heq
  have hsin : Real.sin θ₁ = Real.sin θ₂ := congrArg (fun p : CircleHalfPlane ↦ p.val.1) heq
  have hcos : Real.cos θ₁ = Real.cos θ₂ := by
    have : Real.cos θ₁ - 1 = Real.cos θ₂ - 1 := congrArg (fun p : CircleHalfPlane ↦ p.val.2) heq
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

/-- Every point of `S¹` is `circleParam θ` for some `θ ∈ [0, 2π)`. -/
theorem exists_angle_of_circle {p : CircleHalfPlane}
    (hp : p.val.1 ^ 2 + (p.val.2 + 1) ^ 2 = 1) :
    ∃ θ ∈ Ico 0 (2 * Real.pi), circleParam θ = p := by
  let w : ℂ := ⟨p.val.2 + 1, p.val.1⟩
  have hnorm : ‖w‖ = 1 := by
    rw [Complex.norm_def, Complex.normSq_apply]
    have : (p.val.2 + 1) * (p.val.2 + 1) + p.val.1 * p.val.1 = 1 := by nlinarith
    simp only [w, this, Real.sqrt_one]
  have hw_ne : w ≠ 0 := by
    intro h; rw [h, norm_zero] at hnorm; norm_num at hnorm
  have hcos : Real.cos w.arg = p.val.2 + 1 := by
    have := Complex.cos_arg hw_ne
    rw [hnorm, div_one] at this
    exact this
  have hsin : Real.sin w.arg = p.val.1 := by
    have := Complex.sin_arg w
    rw [hnorm, div_one] at this
    exact this
  by_cases hnonneg : 0 ≤ w.arg
  · refine ⟨w.arg, ⟨hnonneg, lt_of_le_of_lt (Complex.arg_le_pi w) (by linarith [Real.pi_pos])⟩, ?_⟩
    ext
    · exact hsin
    · dsimp [circleParam]; linarith
  · push Not at hnonneg
    refine ⟨w.arg + 2 * Real.pi, ⟨by linarith [Complex.neg_pi_lt_arg w], by linarith⟩, ?_⟩
    ext
    · dsimp [circleParam]; rw [Real.sin_add_two_pi]; exact hsin
    · dsimp [circleParam]; rw [Real.cos_add_two_pi]; linarith

/-- Injective arc along `S¹` between two distinct angles `θ₁, θ₂ ∈ [0, 2π)`. -/
def circleArc (θ₁ θ₂ : ℝ) : Path (circleParam θ₁) (circleParam θ₂) where
  toFun t := circleParam ((1 - (t : ℝ)) * θ₁ + (t : ℝ) * θ₂)
  continuous_toFun := continuous_circleParam.comp (by fun_prop)
  source' := by simp
  target' := by simp

theorem circleArc_injective {θ₁ θ₂ : ℝ} (h₁ : θ₁ ∈ Ico 0 (2 * Real.pi))
    (h₂ : θ₂ ∈ Ico 0 (2 * Real.pi)) (hne : θ₁ ≠ θ₂) :
    Function.Injective (circleArc θ₁ θ₂) := by
  intro s t hst
  have hmem : ∀ u : unitInterval, (1 - (u : ℝ)) * θ₁ + (u : ℝ) * θ₂ ∈ Ico 0 (2 * Real.pi) := by
    intro u
    constructor
    · nlinarith [u.property.1, u.property.2, h₁.1, h₂.1]
    · rcases eq_or_lt_of_le u.property.1 with hu0 | hupos
      · rw [← hu0]; linarith [h₁.2]
      · nlinarith [u.property.2, h₁.2, h₂.2]
  have hangle := circleParam_injOn (hmem s) (hmem t) hst
  have hmul : ((s : ℝ) - (t : ℝ)) * (θ₂ - θ₁) = 0 := by linarith
  ext
  rcases mul_eq_zero.mp hmul with h | h
  · exact sub_eq_zero.mp h
  · exact (hne (sub_eq_zero.mp h).symm).elim

/-- Any point of `circleArc θ₁ θ₂` has `y ≤ 0`, hence is not `zPt`. -/
theorem zPt_notMem_range_circleArc (θ₁ θ₂ : ℝ) : zPt ∉ range (circleArc θ₁ θ₂) := by
  rintro ⟨t, ht⟩
  have hy : Real.cos ((1 - (t : ℝ)) * θ₁ + (t : ℝ) * θ₂) - 1 = 1 :=
    congrArg (fun p : CircleHalfPlane ↦ p.val.2) ht
  linarith [Real.cos_le_one ((1 - (t : ℝ)) * θ₁ + (t : ℝ) * θ₂)]

/-- Concatenated injective path from `a ∈ H \ {origin}` to `b ∈ S¹ \ {origin}` via `origin`. -/
private theorem exists_good_path_H_to_C {a b : CircleHalfPlane}
    (haH : 0 ≤ a.val.2) (hbC : b.val.1 ^ 2 + (b.val.2 + 1) ^ 2 = 1)
    (ha0 : a ≠ origin) (hb0 : b ≠ origin) :
    ∃ p : Path a b, Function.Injective p ∧
      (zPt ∈ range p → (range p ∩ {q : CircleHalfPlane | q.val.2 = 0}).Subsingleton) := by
  obtain ⟨θ, hθ, rfl⟩ := exists_angle_of_circle hbC
  have h0 : circleParam 0 = origin := by ext <;> simp [circleParam, origin]
  have hθpos : 0 < θ := lt_of_le_of_ne hθ.1 (fun h ↦ hb0 (by rw [← h, h0]))
  let p₁ : Path a origin := halfPlaneSeg haH le_rfl
  let p₂ : Path origin (circleParam θ) := (circleArc 0 θ).cast h0.symm rfl
  let p : Path a (circleParam θ) := p₁.trans p₂
  have hp₂_y : ∀ t : unitInterval, 0 < (t : ℝ) → (p₂ t).val.2 < 0 := by
    intro t ht
    change Real.cos ((1 - (t : ℝ)) * 0 + (t : ℝ) * θ) - 1 < 0
    simp only [mul_zero, zero_add]
    have hangle_mem : (t : ℝ) * θ ∈ Ioo 0 (2 * Real.pi) :=
      ⟨mul_pos ht hθpos, by nlinarith [t.property.2, hθ.2]⟩
    have hcos_lt : Real.cos ((t : ℝ) * θ) < 1 := by
      by_contra hge
      push Not at hge
      have hcos1 : Real.cos ((t : ℝ) * θ) = 1 := le_antisymm (Real.cos_le_one _) hge
      have hsin0 : Real.sin ((t : ℝ) * θ) = 0 := by
        have := Real.sin_sq_add_cos_sq ((t : ℝ) * θ)
        nlinarith [sq_nonneg (Real.sin ((t : ℝ) * θ))]
      have heq : circleParam ((t : ℝ) * θ) = circleParam 0 := by
        ext <;> simp [circleParam, hsin0, hcos1]
      have h0eq := circleParam_injOn ⟨hangle_mem.1.le, hangle_mem.2⟩
        ⟨le_rfl, by positivity⟩ heq
      linarith [hangle_mem.1]
    linarith
  have hinj : Function.Injective p := by
    intro s t hst
    by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
    · simp only [p, Path.trans_apply, hs, ht, ↓reduceDIte] at hst
      have := halfPlaneSeg_injective haH le_rfl ha0 hst
      ext; have := congrArg Subtype.val this; dsimp at this; linarith
    · push Not at ht
      simp only [p, Path.trans_apply, hs, not_le.mpr ht, ↓reduceDIte] at hst
      have h1 : 0 ≤ (p₁ ⟨2 * (s : ℝ), by constructor <;> linarith [s.property.1]⟩).val.2 :=
        add_nonneg (mul_nonneg (sub_nonneg.mpr (by linarith)) haH)
          (mul_nonneg (by linarith [s.property.1]) le_rfl)
      have h2 := hp₂_y ⟨2 * (t : ℝ) - 1, by constructor <;> linarith [t.property.2]⟩
        (by dsimp; linarith)
      rw [hst] at h1
      linarith
    · push Not at hs
      simp only [p, Path.trans_apply, not_le.mpr hs, ht, ↓reduceDIte] at hst
      have h1 : 0 ≤ (p₁ ⟨2 * (t : ℝ), by constructor <;> linarith [t.property.1]⟩).val.2 :=
        add_nonneg (mul_nonneg (sub_nonneg.mpr (by linarith)) haH)
          (mul_nonneg (by linarith [t.property.1]) le_rfl)
      have h2 := hp₂_y ⟨2 * (s : ℝ) - 1, by constructor <;> linarith [s.property.2]⟩
        (by dsimp; linarith)
      rw [← hst] at h1
      linarith
    · push Not at hs ht
      simp only [p, Path.trans_apply, not_le.mpr hs, not_le.mpr ht, ↓reduceDIte] at hst
      have := circleArc_injective ⟨le_rfl, by positivity⟩ hθ hθpos.ne hst
      ext; have := congrArg Subtype.val this; dsimp at this; linarith
  refine ⟨p, hinj, fun hz ↦ ?_⟩
  have hz₁ : zPt ∈ range p₁ := by
    obtain ⟨u, hu⟩ := hz
    by_cases hle : (u : ℝ) ≤ 1 / 2
    · simp only [p, Path.trans_apply, hle, ↓reduceDIte] at hu
      exact ⟨⟨2 * (u : ℝ), by constructor <;> linarith [u.property.1]⟩, hu⟩
    · simp only [p, Path.trans_apply, hle, ↓reduceDIte] at hu
      exact (zPt_notMem_range_circleArc 0 θ ⟨_, hu⟩).elim
  have hsub₁ := halfPlaneSeg_inter_y_zero_subsingleton haH le_rfl hz₁
  refine hsub₁.anti ?_
  rintro q ⟨⟨u, rfl⟩, hq0⟩
  by_cases hle : (u : ℝ) ≤ 1 / 2
  · simp only [p, Path.trans_apply, hle, ↓reduceDIte] at hq0 ⊢
    exact ⟨⟨_, rfl⟩, hq0⟩
  · push Not at hle
    simp only [p, Path.trans_apply, not_le.mpr hle, ↓reduceDIte] at hq0
    have hlt := hp₂_y ⟨2 * (u : ℝ) - 1, by constructor <;> linarith [u.property.2]⟩
      (by dsimp; linarith)
    have hq0' : (p₂ ⟨2 * (u : ℝ) - 1, by constructor <;> linarith [u.property.2]⟩).val.2 = 0 := hq0
    linarith

/-- Any two distinct points of `CircleHalfPlane` are joined by an injective path that meets
`{y = 0}` in at most one point whenever it passes through `zPt`. -/
theorem exists_good_path (a b : CircleHalfPlane) (hab : a ≠ b) :
    ∃ p : Path a b, Function.Injective p ∧
      (zPt ∈ range p → (range p ∩ {q : CircleHalfPlane | q.val.2 = 0}).Subsingleton) := by
  rcases a.property with haH | haC <;> rcases b.property with hbH | hbC
  · exact ⟨halfPlaneSeg haH hbH, halfPlaneSeg_injective haH hbH hab,
      halfPlaneSeg_inter_y_zero_subsingleton haH hbH⟩
  · by_cases ha0 : a = origin
    · subst ha0
      obtain ⟨θ, hθ, rfl⟩ := exists_angle_of_circle hbC
      have h0 : circleParam 0 = origin := by ext <;> simp [circleParam, origin]
      have hθne : 0 ≠ θ := fun h ↦ hab (h0.symm.trans (congrArg circleParam h))
      refine ⟨(circleArc 0 θ).cast h0.symm rfl, ?_, fun hz ↦ ?_⟩
      · intro s t hst
        exact circleArc_injective ⟨le_rfl, by positivity⟩ hθ hθne hst
      · exact (zPt_notMem_range_circleArc 0 θ hz).elim
    · by_cases hb0 : b = origin
      · subst hb0
        exact ⟨halfPlaneSeg haH le_rfl, halfPlaneSeg_injective haH le_rfl hab,
          halfPlaneSeg_inter_y_zero_subsingleton haH le_rfl⟩
      · exact exists_good_path_H_to_C haH hbC ha0 hb0
  · by_cases hb0 : b = origin
    · subst hb0
      obtain ⟨θ, hθ, rfl⟩ := exists_angle_of_circle haC
      have h0 : circleParam 0 = origin := by ext <;> simp [circleParam, origin]
      have hθne : θ ≠ 0 := fun h ↦ hab (by rw [h, h0])
      refine ⟨(circleArc θ 0).cast rfl h0.symm, ?_, fun hz ↦ ?_⟩
      · intro s t hst
        exact circleArc_injective hθ ⟨le_rfl, by positivity⟩ hθne hst
      · exact (zPt_notMem_range_circleArc θ 0 hz).elim
    · by_cases ha0 : a = origin
      · subst ha0
        exact ⟨halfPlaneSeg le_rfl hbH, halfPlaneSeg_injective le_rfl hbH hab,
          halfPlaneSeg_inter_y_zero_subsingleton le_rfl hbH⟩
      · obtain ⟨q, hqinj, hqsub⟩ := exists_good_path_H_to_C hbH haC hb0 ha0
        have hrange : range q.symm = range q := by
          ext x
          exact ⟨fun ⟨u, hu⟩ ↦ ⟨unitInterval.symm u, hu⟩,
            fun ⟨u, hu⟩ ↦ ⟨unitInterval.symm u, by simpa [Path.symm_apply] using hu⟩⟩
        refine ⟨q.symm, fun s t hst ↦ unitInterval.symm_bijective.injective (hqinj hst),
          fun hz ↦ ?_⟩
        rw [hrange] at hz ⊢
        exact hqsub hz
  · obtain ⟨θ₁, hθ₁, rfl⟩ := exists_angle_of_circle haC
    obtain ⟨θ₂, hθ₂, rfl⟩ := exists_angle_of_circle hbC
    have hne : θ₁ ≠ θ₂ := fun h ↦ hab (congrArg circleParam h)
    exact ⟨circleArc θ₁ θ₂, circleArc_injective hθ₁ hθ₂ hne,
      fun hz ↦ (zPt_notMem_range_circleArc θ₁ θ₂ hz).elim⟩

/-! ### Circle inclusion and retraction -/

/-- Continuous inclusion `Circle → CircleHalfPlane` sending `w ↦ (w.im, w.re - 1)`. -/
def circleIncl : C(Circle, CircleHalfPlane) where
  toFun w := ⟨((w : ℂ).im, (w : ℂ).re - 1), Or.inr (by
    have h := Circle.normSq_coe w
    rw [Complex.normSq_apply] at h
    nlinarith)⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _
    · exact Complex.continuous_im.comp continuous_subtypeVal
    · exact (Complex.continuous_re.comp continuous_subtypeVal).sub continuous_const

/-- Underlying map of the retraction `CircleHalfPlane → Circle`. -/
def circleRetractFun (p : CircleHalfPlane) : Circle :=
  if h : 0 ≤ p.val.2 then 1
  else ⟨⟨p.val.2 + 1, p.val.1⟩, mem_sphere_zero_iff_norm.mpr (by
    rw [Complex.norm_def, Complex.normSq_apply]
    have hC : p.val.1 ^ 2 + (p.val.2 + 1) ^ 2 = 1 := p.property.resolve_left h
    have : (p.val.2 + 1) * (p.val.2 + 1) + p.val.1 * p.val.1 = 1 := by nlinarith
    simp [this])⟩

theorem circleRetractFun_of_nonneg {p : CircleHalfPlane} (h : 0 ≤ p.val.2) :
    circleRetractFun p = 1 := by
  simp [circleRetractFun, h]

theorem circleRetractFun_coe_of_circle {p : CircleHalfPlane}
    (hC : p.val.1 ^ 2 + (p.val.2 + 1) ^ 2 = 1) :
    (circleRetractFun p : ℂ) = ⟨p.val.2 + 1, p.val.1⟩ := by
  by_cases h : 0 ≤ p.val.2
  · rw [circleRetractFun_of_nonneg h]
    have h0 := eq_origin_of_halfPlane_and_circle h hC
    have hx : p.val.1 = 0 := congrArg (fun q : CircleHalfPlane ↦ q.val.1) h0
    have hy : p.val.2 = 0 := congrArg (fun q : CircleHalfPlane ↦ q.val.2) h0
    apply Complex.ext <;> simp [hx, hy]
  · simp [circleRetractFun, h]

/-- Continuous retraction `CircleHalfPlane → Circle` collapsing the upper half-plane to `1`. -/
def circleRetract : C(CircleHalfPlane, Circle) where
  toFun := circleRetractFun
  continuous_toFun := by
    let F₁ : Set CircleHalfPlane := {p | 0 ≤ p.val.2}
    let F₂ : Set CircleHalfPlane := {p | p.val.1 ^ 2 + (p.val.2 + 1) ^ 2 = 1}
    have hF₁ : IsClosed F₁ :=
      isClosed_le continuous_const (continuous_snd.comp continuous_subtypeVal)
    have hF₂ : IsClosed F₂ := isClosed_eq
      (((continuous_fst.comp continuous_subtypeVal).pow 2).add
        (((continuous_snd.comp continuous_subtypeVal).add continuous_const).pow 2))
      continuous_const
    have hcov : F₁ ∪ F₂ = univ := by
      ext p; simp only [F₁, F₂, mem_union, Set.mem_ofPred_eq, mem_univ, iff_true]; exact p.property
    rw [← continuousOn_univ, ← hcov]
    refine ContinuousOn.union_of_isClosed ?_ ?_ hF₁ hF₂
    · exact (continuousOn_const (c := (1 : Circle))).congr fun p hp ↦
        circleRetractFun_of_nonneg hp
    · have hcontC : Continuous (fun p : CircleHalfPlane ↦ (⟨p.val.2 + 1, p.val.1⟩ : ℂ)) :=
        Complex.equivRealProdCLM.symm.continuous.comp (Continuous.prodMk
          ((continuous_snd.comp continuous_subtypeVal).add continuous_const)
          (continuous_fst.comp continuous_subtypeVal))
      have hcontF₂ : ContinuousOn (fun p : CircleHalfPlane ↦ (circleRetractFun p : ℂ)) F₂ :=
        hcontC.continuousOn.congr fun p hp ↦ circleRetractFun_coe_of_circle hp
      exact continuousOn_iff_continuous_domRestrict.mpr
        (Continuous.subtype_mk (continuousOn_iff_continuous_domRestrict.mp hcontF₂) _)

theorem circleRetract_comp_circleIncl :
    circleRetract.comp circleIncl = ContinuousMap.id Circle := by
  ext w
  change (circleRetractFun (circleIncl w) : ℂ) = (w : ℂ)
  have hC : (circleIncl w).val.1 ^ 2 + ((circleIncl w).val.2 + 1) ^ 2 = 1 := by
    have h := Circle.normSq_coe w
    rw [Complex.normSq_apply] at h
    dsimp [circleIncl]
    nlinarith
  rw [circleRetractFun_coe_of_circle hC]
  apply Complex.ext <;> simp [circleIncl]

/-- `circleRetract` remains continuous on `ClusterSpace data` whenever `d`, `z`, and `B` lie in
the upper half-plane `{y ≥ 0}`. -/
theorem continuous_circleRetract_cluster (data : ClusterData CircleHalfPlane)
    (hdH : ∀ n, 0 ≤ (data.d n).val.2) (hzH : 0 ≤ data.z.val.2)
    (hBH : ∀ b ∈ data.B, 0 ≤ b.val.2) :
    Continuous (fun x : ClusterSpace data ↦ circleRetract x.val) := by
  rw [continuous_def]
  intro V hV
  rw [ClusterSpace.isOpen_iff]
  have hpre : ClusterSpace.mk (data := data) ⁻¹'
      ((fun x : ClusterSpace data ↦ circleRetract x.val) ⁻¹' V) = circleRetract ⁻¹' V := rfl
  rw [hpre]
  refine ⟨hV.preimage circleRetract.continuous, ?_, ?_⟩
  · rintro ⟨x, hxV, ⟨n, rfl⟩⟩
    have h1V : (1 : Circle) ∈ V := by
      have : circleRetract (data.d n) = 1 := circleRetractFun_of_nonneg (hdH n)
      rwa [← this]
    have hsub : range data.d \ (circleRetract ⁻¹' V) = ∅ := by
      ext u
      simp only [Set.mem_sdiff, mem_preimage, mem_empty_iff_false, iff_false, not_and, not_not]
      rintro ⟨m, rfl⟩
      have : circleRetract (data.d m) = 1 := circleRetractFun_of_nonneg (hdH m)
      rwa [this]
    rw [hsub]; exact finite_empty
  · intro hzV
    have h1V : (1 : Circle) ∈ V := by
      have : circleRetract data.z = 1 := circleRetractFun_of_nonneg hzH
      rwa [← this]
    have hsub : data.B \ (circleRetract ⁻¹' V) = ∅ := by
      ext b
      simp only [Set.mem_sdiff, mem_preimage, mem_empty_iff_false, iff_false, not_and, not_not]
      intro hbB
      have : circleRetract b = 1 := circleRetractFun_of_nonneg (hBH b hbB)
      rwa [this]
    rw [hsub]; exact finite_empty

/-- `ClusterSpace data` has `¬TrivialFirstHomologySpace` whenever `d`, `z`, and `B` lie in the
upper half-plane `{y ≥ 0}`. -/
theorem not_trivialFirstHomologySpace_cluster (data : ClusterData CircleHalfPlane)
    (hdH : ∀ n, 0 ≤ (data.d n).val.2) (hzH : 0 ≤ data.z.val.2)
    (hBH : ∀ b ∈ data.B, 0 ≤ b.val.2) :
    ¬TrivialFirstHomologySpace (ClusterSpace data) := by
  let i : C(Circle, ClusterSpace data) :=
    ⟨ClusterSpace.mk ∘ circleIncl, ClusterSpace.continuous_mk.comp circleIncl.continuous⟩
  let r : C(ClusterSpace data, Circle) :=
    ⟨fun x ↦ circleRetract x.val, continuous_circleRetract_cluster data hdH hzH hBH⟩
  refine not_trivialFirstHomology_of_retract_circle i r ?_
  ext w
  exact congrArg Subtype.val
    (congrFun (congrArg DFunLike.coe circleRetract_comp_circleIncl) w)

end CircleHalfPlane

/-! ### The space `Y_D(S¹)` (`circle-half-plane-cluster-sequence`) -/

/-- `ClusterData` for `Y_D(S¹)`: cofinite cluster on `D = {(0, n + 2)}` and no absorbing point. -/
def clusterData : ClusterData CircleHalfPlane where
  d := CircleHalfPlane.dPt
  z := CircleHalfPlane.zPt
  B := ∅
  hdSep := CircleHalfPlane.hdSep
  hzSep := CircleHalfPlane.hzSep
  hBClosed := isClosed_empty
  hzNotMemB := notMem_empty _
  hBSep := fun _ _ h ↦ h.elim
  hdNotIsolated := CircleHalfPlane.hdNotIsolated

/-- The space `Y_D(S¹)`: circle wedge half-plane with a cofinite-cluster sequence `D`. -/
abbrev Space : Type := ClusterSpace clusterData

namespace Space

/-- `Y_D(S¹)` is nonempty. -/
instance instNonempty : Nonempty Space := ⟨ClusterSpace.mk CircleHalfPlane.origin⟩

/-- `Y_D(S¹)` is connected by embedded arcs. -/
theorem embeddedArcConnected : EmbeddedArcs.Connected Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : x.val ≠ y.val := fun h ↦ hxy (ClusterSpace.ext h)
  obtain ⟨p, hinj, _⟩ := CircleHalfPlane.exists_good_path x.val y.val hne
  refine ⟨p.map ClusterSpace.continuous_mk,
    ClusterSpace.isEmbedding_of_path p hinj (fun _ ↦ by
      change (range p ∩ ∅).Finite
      simp)⟩

/-- `Y_D(S¹)` is semiregular. -/
theorem semiregularSpace : SemiregularSpace Space :=
  ClusterSpace.semiregularSpace clusterData (Or.inl rfl) (Or.inl rfl)

/-- `Y_D(S¹)` is not weak Hausdorff. -/
theorem not_weakHausdorffSpace : ¬WeakHausdorffSpace Space :=
  ClusterSpace.not_weakHausdorffSpace clusterData

/-- `Y_D(S¹)` is not k₂-Hausdorff. -/
theorem not_kTwoHausdorff : ¬CompactTests.KTwoHausdorff Space :=
  ClusterSpace.not_kTwoHausdorff clusterData

/-- `Y_D(S¹)` is not locally Hausdorff. -/
theorem not_locallyHausdorffSpace : ¬LocallyHausdorffSpace Space :=
  ClusterSpace.not_locallyHausdorffSpace clusterData

/-- `Y_D(S¹)` is not sober. -/
theorem not_soberSpace : ¬SoberSpace Space :=
  ClusterSpace.not_soberSpace clusterData

/-- `Y_D(S¹)` is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space :=
  ClusterSpace.not_firstCountableTopology clusterData

/-- `Y_D(S¹)` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace Space :=
  ClusterSpace.not_homogeneousSpace clusterData (g := CircleHalfPlane.southPole)
    (by
      rintro ⟨n, hn⟩
      have hy : ((n : ℝ) + 2) = -2 := congrArg (fun p : CircleHalfPlane ↦ p.val.2) hn
      linarith [Nat.cast_nonneg (α := ℝ) n])
    (by
      intro h
      have hy : (-2 : ℝ) = 1 := congrArg (fun p : CircleHalfPlane ↦ p.val.2) h
      norm_num at hy)

/-- `Y_D(S¹)` does not have trivial first homology. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace Space :=
  CircleHalfPlane.not_trivialFirstHomologySpace_cluster clusterData
    (fun n ↦ by dsimp [clusterData, CircleHalfPlane.dPt]; positivity)
    (by dsimp [clusterData, CircleHalfPlane.zPt]; norm_num)
    (fun _ h ↦ h.elim)

end Space

end TopologyByExample.CircleHalfPlaneCluster

